import 'models.dart';
import 'strategy.dart';

class StrategyEngine {
  const StrategyEngine(this.strategy);

  final Strategy strategy;

  StrategyRunOutput run(
    List<Instrument> instruments,
    Map<String, List<DailyBar>> barsByInstrument,
  ) {
    final allEvaluations = <StrategyEvaluation>[];
    final evaluations =
        <({Instrument instrument, StrategyEvaluation evaluation})>[];
    for (final instrument in instruments) {
      final evaluation = strategy.evaluate(
        StrategyContext(
          instrument: instrument,
          bars: barsByInstrument[instrument.id] ?? const [],
        ),
      );
      allEvaluations.add(evaluation);
      if (evaluation.eligible && evaluation.score >= 70) {
        evaluations.add((instrument: instrument, evaluation: evaluation));
      }
    }
    evaluations.sort((left, right) {
      final score = right.evaluation.score.compareTo(left.evaluation.score);
      if (score != 0) return score;
      final momentum = (right.evaluation.components['Momentum'] ?? 0).compareTo(
        left.evaluation.components['Momentum'] ?? 0,
      );
      if (momentum != 0) return momentum;
      return left.instrument.symbol.compareTo(right.instrument.symbol);
    });
    final candidates = [
      for (var index = 0; index < evaluations.length && index < 5; index++)
        RankedCandidate(
          instrument: evaluations[index].instrument,
          evaluation: evaluations[index].evaluation,
          rank: index + 1,
        ),
    ];
    return StrategyRunOutput(
      evaluations: List.unmodifiable(allEvaluations),
      candidates: List.unmodifiable(candidates),
    );
  }

  List<RankedCandidate> rank(
    List<Instrument> instruments,
    Map<String, List<DailyBar>> barsByInstrument,
  ) => run(instruments, barsByInstrument).candidates;
}
