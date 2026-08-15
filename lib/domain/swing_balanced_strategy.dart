import 'dart:math' as math;

import 'models.dart';
import 'strategy.dart';

class SwingBalancedStrategy implements Strategy {
  const SwingBalancedStrategy();

  @override
  String get id => 'swing_balanced';

  @override
  int get version => 1;

  @override
  int get minimumSessions => 220;

  @override
  StrategyEvaluation evaluate(StrategyContext context) {
    final ordered = [...context.bars]
      ..sort((left, right) => left.date.compareTo(right.date));
    if (ordered.length < minimumSessions) {
      return _ineligible(
        context.instrument.id,
        'Se requieren al menos 220 sesiones.',
      );
    }

    final closes = ordered.map((bar) => bar.close).toList(growable: false);
    final turnovers = ordered
        .map((bar) => bar.turnover)
        .toList(growable: false);
    if (closes.any((value) => !value.isFinite || value <= 0)) {
      return _ineligible(
        context.instrument.id,
        'La serie contiene cierres invalidos.',
      );
    }
    final recentTurnovers = turnovers.sublist(turnovers.length - 60);
    final validTurnoverDays = recentTurnovers
        .where((value) => value > 0)
        .length;
    if (validTurnoverDays < 48) {
      return _ineligible(
        context.instrument.id,
        'No hay suficiente historial de liquidez.',
      );
    }
    final medianTurnover = _median(
      recentTurnovers.where((value) => value > 0).toList(growable: false),
    );
    final minimumTurnover =
        context.instrument.region == MarketRegion.unitedStates
        ? 5000000.0
        : 2000000.0;
    if (medianTurnover < minimumTurnover) {
      return _ineligible(
        context.instrument.id,
        'La liquidez negociada es insuficiente para esta estrategia.',
      );
    }

    final ema20 = _emaSeries(closes, 20);
    final ema50 = _emaSeries(closes, 50);
    final ema200 = _emaSeries(closes, 200);
    final close = closes.last;
    final reasons = <String>[];
    final risks = <String>[];

    var trend = 0.0;
    if (close > ema20.last) trend += 8;
    if (ema20.last > ema50.last) trend += 8;
    if (ema50.last > ema200.last) trend += 10;
    if (ema20.last > ema20[ema20.length - 11]) trend += 4;
    if (trend >= 22) {
      reasons.add('La tendencia de corto y mediano plazo es positiva.');
    } else if (close < ema50.last) {
      risks.add('El precio esta por debajo de su tendencia de 50 sesiones.');
    }

    final roc20 = _percentChange(close, closes[closes.length - 21]);
    final roc60 = _percentChange(close, closes[closes.length - 61]);
    final rsi = _rsi(closes, 14);
    var momentum = 0.0;
    if (roc20 > 0) momentum += math.min(10, roc20 / 15 * 10);
    if (roc60 > 0) momentum += math.min(8, roc60 / 30 * 8);
    if (rsi >= 50 && rsi <= 70) {
      momentum += 7;
    } else if (rsi >= 45 && rsi <= 75) {
      momentum += 4;
    }
    if (momentum >= 17) {
      reasons.add('El momentum acompana la tendencia.');
    }
    if (rsi > 75) {
      risks.add('El RSI indica una extension elevada.');
    }
    if (roc20 < 0) {
      risks.add('El rendimiento de las ultimas 20 sesiones es negativo.');
    }

    final last5Turnover = _average(turnovers.sublist(turnovers.length - 5));
    final prior20Turnover = _average(
      turnovers.sublist(turnovers.length - 25, turnovers.length - 5),
    );
    final relativeTurnover = prior20Turnover == 0
        ? 0
        : last5Turnover / prior20Turnover;
    var participation = 5.0;
    participation += switch (relativeTurnover) {
      >= 1.5 => 10,
      >= 1.2 => 8,
      >= 1.0 => 5,
      _ => 2,
    };
    if (relativeTurnover >= 1.2) {
      reasons.add('La participacion reciente es mayor de lo habitual.');
    } else if (relativeTurnover < 0.8) {
      risks.add('La participacion reciente esta por debajo de lo habitual.');
    }

    final returns = <double>[
      for (var index = closes.length - 20; index < closes.length; index++)
        math.log(closes[index] / closes[index - 1]),
    ];
    final annualizedVolatility =
        _standardDeviation(returns) * math.sqrt(252) * 100;
    final drawdown = _maxDrawdown(closes.sublist(closes.length - 60));
    var riskQuality = switch (annualizedVolatility) {
      >= 15 && <= 45 => 10.0,
      < 15 => 8.0,
      <= 60 => 6.0,
      _ => 0.0,
    };
    riskQuality += switch (drawdown) {
      <= 10 => 5,
      <= 20 => 3,
      _ => 0,
    };
    if (annualizedVolatility > 60) {
      risks.add('La volatilidad reciente es muy alta.');
    }
    if (drawdown > 20) {
      risks.add('La serie presenta un drawdown reciente mayor a 20 %.');
    }

    final high60 = closes.sublist(closes.length - 60).reduce(math.max);
    final distanceToHigh = (high60 - close) / high60 * 100;
    final extension = (close - ema20.last) / ema20.last * 100;
    var position = switch (distanceToHigh) {
      >= 0 && <= 7 => 8.0,
      <= 15 => 5.0,
      _ => 2.0,
    };
    position += switch (extension) {
      >= 0 && <= 8 => 7,
      > 8 => 2,
      _ => 0,
    };
    if (distanceToHigh <= 7 && extension <= 8) {
      reasons.add(
        'El precio esta cerca de maximos sin alejarse demasiado de su media.',
      );
    }
    if (extension > 10) {
      risks.add('El precio esta muy separado de su media de 20 sesiones.');
    }

    final components = <String, double>{
      'Tendencia': trend,
      'Momentum': momentum,
      'Participacion': participation,
      'Riesgo': riskQuality,
      'Posicion tecnica': position,
    };
    final rawScore = components.values.fold<double>(
      0,
      (sum, value) => sum + value,
    );
    final score = (rawScore.clamp(0, 100) * 10).round() / 10;
    if (reasons.isEmpty) {
      reasons.add('La serie cumple los requisitos minimos de analisis.');
    }

    return StrategyEvaluation(
      instrumentId: context.instrument.id,
      score: score,
      eligible: true,
      components: components,
      favorableReasons: reasons,
      risks: risks,
    );
  }

  StrategyEvaluation _ineligible(String instrumentId, String reason) =>
      StrategyEvaluation(
        instrumentId: instrumentId,
        score: 0,
        eligible: false,
        components: const {},
        favorableReasons: const [],
        risks: [reason],
      );

  List<double> _emaSeries(List<double> values, int period) {
    final multiplier = 2 / (period + 1);
    final result = <double>[values.first];
    for (var index = 1; index < values.length; index++) {
      result.add((values[index] - result.last) * multiplier + result.last);
    }
    return result;
  }

  double _rsi(List<double> values, int period) {
    var gains = 0.0;
    var losses = 0.0;
    for (var index = values.length - period; index < values.length; index++) {
      final change = values[index] - values[index - 1];
      if (change >= 0) {
        gains += change;
      } else {
        losses -= change;
      }
    }
    if (losses == 0) return 100;
    final relativeStrength = (gains / period) / (losses / period);
    return 100 - (100 / (1 + relativeStrength));
  }

  double _maxDrawdown(List<double> values) {
    var peak = values.first;
    var drawdown = 0.0;
    for (final value in values) {
      peak = math.max(peak, value);
      drawdown = math.max(drawdown, (peak - value) / peak * 100);
    }
    return drawdown;
  }

  double _standardDeviation(List<double> values) {
    final average = _average(values);
    final variance =
        values
            .map((value) => math.pow(value - average, 2).toDouble())
            .fold<double>(0, (sum, value) => sum + value) /
        values.length;
    return math.sqrt(variance);
  }

  double _average(List<double> values) =>
      values.fold<double>(0, (sum, value) => sum + value) / values.length;

  double _median(List<double> values) {
    final sorted = [...values]..sort();
    final middle = sorted.length ~/ 2;
    if (sorted.length.isOdd) return sorted[middle];
    return (sorted[middle - 1] + sorted[middle]) / 2;
  }

  double _percentChange(double current, double previous) =>
      (current - previous) / previous * 100;
}
