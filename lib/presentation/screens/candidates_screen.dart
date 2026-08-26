import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers.dart';
import '../instrument_detail_screen.dart';
import '../widgets/instrument_card.dart';

class CandidatesScreen extends ConsumerWidget {
  const CandidatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    if (state.candidates.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_graph, size: 54),
              const SizedBox(height: 14),
              Text(
                'Aún no hay candidatas',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              const Text(
                'Actualiza el análisis completo. Aquí aparecerán como máximo cinco acciones.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: state.isSyncing
                    ? null
                    : ref.read(appControllerProvider.notifier).refreshAll,
                icon: const Icon(Icons.sync),
                label: const Text('Actualizar análisis'),
              ),
            ],
          ),
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        Text(
          'La puntuación resume tendencia, momentum, participación y riesgo. Son señales para revisar, no órdenes de compra o venta.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        for (final candidate in state.candidates)
          InstrumentCard(
            instrument: candidate.instrument,
            quote: state.quotes[candidate.instrument.id],
            subtitle:
                '#${candidate.rank} · ${candidate.evaluation.score.toStringAsFixed(0)} puntos · ${candidate.evaluation.favorableReasons.first}',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => InstrumentDetailScreen(
                  instrument: candidate.instrument,
                  candidate: candidate,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
