import 'models.dart';

class StrategyContext {
  const StrategyContext({required this.instrument, required this.bars});

  final Instrument instrument;
  final List<DailyBar> bars;
}

class StrategyEvaluation {
  const StrategyEvaluation({
    required this.instrumentId,
    required this.score,
    required this.eligible,
    required this.components,
    required this.favorableReasons,
    required this.risks,
  });

  final String instrumentId;
  final double score;
  final bool eligible;
  final Map<String, double> components;
  final List<String> favorableReasons;
  final List<String> risks;
}

class RankedCandidate {
  const RankedCandidate({
    required this.instrument,
    required this.evaluation,
    required this.rank,
  });

  final Instrument instrument;
  final StrategyEvaluation evaluation;
  final int rank;
}

class StrategyRunOutput {
  const StrategyRunOutput({
    required this.evaluations,
    required this.candidates,
  });

  final List<StrategyEvaluation> evaluations;
  final List<RankedCandidate> candidates;
}

abstract interface class Strategy {
  String get id;
  int get version;
  int get minimumSessions;

  StrategyEvaluation evaluate(StrategyContext context);
}
