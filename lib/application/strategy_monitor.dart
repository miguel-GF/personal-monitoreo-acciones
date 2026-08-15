import 'package:uuid/uuid.dart';

import '../data/database/app_database.dart';
import '../data/market_repository.dart';
import '../domain/strategy.dart';
import '../domain/strategy_engine.dart';
import '../domain/swing_balanced_strategy.dart';
import '../infrastructure/notification_service.dart';

class StrategyMonitorResult {
  const StrategyMonitorResult({
    required this.candidates,
    required this.changes,
  });

  final List<RankedCandidate> candidates;
  final List<String> changes;
}

class StrategyMonitor {
  StrategyMonitor({
    required this.database,
    required this.repository,
    required this.notifications,
    StrategyEngine? engine,
  }) : _engine = engine ?? const StrategyEngine(SwingBalancedStrategy());

  final AppDatabase database;
  final MarketRepository repository;
  final NotificationService notifications;
  final StrategyEngine _engine;
  final _uuid = const Uuid();

  Future<StrategyMonitorResult> evaluate({required bool notify}) async {
    final previousCandidates = await database.loadLatestCandidates();
    final instruments = await database.getActiveInstruments();
    final bars = await repository.loadAllBars();
    if (bars.values.every(
      (history) => history.length < _engine.strategy.minimumSessions,
    )) {
      return StrategyMonitorResult(
        candidates: previousCandidates,
        changes: const [],
      );
    }

    final output = _engine.run(instruments, bars);
    await database.saveStrategyRunResults(
      runId: _uuid.v4(),
      strategyId: _engine.strategy.id,
      strategyVersion: _engine.strategy.version,
      startedAt: DateTime.now().toUtc(),
      evaluations: output.evaluations,
      candidates: output.candidates,
    );

    final previousById = {
      for (final candidate in previousCandidates)
        candidate.instrument.id: candidate,
    };
    final previousIds = previousById.keys.toSet();
    final currentIds = output.candidates
        .map((candidate) => candidate.instrument.id)
        .toSet();
    final changes = <String>[];
    final notificationMessages = <String>[];
    final alertKeys = <String>[];
    final session = DateTime.now().toUtc().toIso8601String().substring(0, 10);

    if (previousIds.isNotEmpty) {
      for (final candidate in output.candidates) {
        final previous = previousById[candidate.instrument.id];
        if (previous == null) {
          changes.add('${candidate.instrument.symbol} entró al top 5.');
          await _recordAlert(
            key:
                '${candidate.instrument.id}:entry:$session:${_engine.strategy.version}',
            instrumentId: candidate.instrument.id,
            type: 'candidate_entry',
            storedMessage: '${candidate.instrument.symbol} entró a candidatas.',
            notificationMessage:
                '${candidate.instrument.symbol} entró al top 5',
            keys: alertKeys,
            messages: notificationMessages,
          );
          continue;
        }

        final scoreDrop = previous.evaluation.score - candidate.evaluation.score;
        final newRisks = candidate.evaluation.risks
            .where((risk) => !previous.evaluation.risks.contains(risk))
            .toList(growable: false);
        if (scoreDrop < 15 && newRisks.isEmpty) continue;

        final detail = scoreDrop >= 15
            ? 'su puntuación bajó ${scoreDrop.toStringAsFixed(0)} puntos'
            : newRisks.first;
        changes.add('${candidate.instrument.symbol}: $detail.');
        await _recordAlert(
          key:
              '${candidate.instrument.id}:risk:$session:${_engine.strategy.version}',
          instrumentId: candidate.instrument.id,
          type: 'candidate_risk',
          storedMessage: '${candidate.instrument.symbol}: $detail.',
          notificationMessage: '${candidate.instrument.symbol}: $detail',
          keys: alertKeys,
          messages: notificationMessages,
        );
      }

      for (final previousId in previousIds.difference(currentIds)) {
        final symbol = previousById[previousId]!.instrument.symbol;
        changes.add('$symbol salió del top 5.');
        await _recordAlert(
          key: '$previousId:exit:$session:${_engine.strategy.version}',
          instrumentId: previousId,
          type: 'candidate_exit',
          storedMessage: '$symbol salió de candidatas.',
          notificationMessage: '$symbol salió del top 5',
          keys: alertKeys,
          messages: notificationMessages,
        );
      }
    }

    final notificationsEnabled =
        await database.readSetting('notifications_enabled') != 'false';
    if (notify && notificationsEnabled && notificationMessages.isNotEmpty) {
      await notifications.showStrategyChanges(notificationMessages);
      await database.markAlertsNotified(alertKeys);
    }
    return StrategyMonitorResult(
      candidates: output.candidates,
      changes: List.unmodifiable(changes),
    );
  }

  Future<void> _recordAlert({
    required String key,
    required String instrumentId,
    required String type,
    required String storedMessage,
    required String notificationMessage,
    required List<String> keys,
    required List<String> messages,
  }) async {
    final inserted = await database.insertAlertIfNew(
      dedupeKey: key,
      instrumentId: instrumentId,
      type: type,
      message: storedMessage,
    );
    if (!inserted) return;
    keys.add(key);
    messages.add(notificationMessage);
  }
}
