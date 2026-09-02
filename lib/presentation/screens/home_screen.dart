import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../application/app_state.dart';
import '../../application/providers.dart';
import '../../domain/models.dart';
import '../../domain/strategy.dart';
import '../instrument_detail_screen.dart';
import '../text_utils.dart';
import '../widgets/instrument_card.dart';
import '../widgets/section_header.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({required this.onOpenSettings, super.key});

  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    if (!state.initialized) {
      return const Center(child: CircularProgressIndicator());
    }
    return RefreshIndicator(
      onRefresh: ref.read(appControllerProvider.notifier).refreshQuick,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          _StatusCard(state: state),
          if (state.quotes.isEmpty) ...[
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Primero conecta tus datos',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '1. Configura al menos un proveedor en Ajustes.\n'
                      '2. En Universo, agrega acciones al Universo de análisis o a Mis acciones.\n'
                      '3. Regresa aquí y pulsa Actualizar análisis completo.',
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: onOpenSettings,
                      icon: const Icon(Icons.key),
                      label: const Text('Configurar proveedores'),
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (state.recentChanges.isNotEmpty) ...[
            const SectionHeader(
              'Qué cambió',
              description: 'Desde el análisis anterior.',
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final (index, change)
                        in state.recentChanges.take(4).indexed) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 3),
                            child: Icon(Icons.change_circle_outlined, size: 18),
                          ),
                          const SizedBox(width: 9),
                          Expanded(child: Text(change)),
                        ],
                      ),
                      if (index < state.recentChanges.take(4).length - 1)
                        const SizedBox(height: 9),
                    ],
                  ],
                ),
              ),
            ),
          ],
          SectionHeader(
            'Mis acciones',
            description: 'Las acciones que tienes o quieres vigilar de cerca.',
            action: Text('${state.personal.length}/5'),
          ),
          if (state.personal.isEmpty)
            const _EmptyMessage(
              icon: Icons.star_outline,
              message: 'Agrega aquí las acciones que tienes o quieres vigilar.',
            )
          else
            for (final instrument in state.personal)
              InstrumentCard(
                instrument: instrument,
                quote: state.quotes[instrument.id],
                trailing: IconButton(
                  tooltip: 'Quitar de Mis acciones',
                  onPressed: () => ref
                      .read(appControllerProvider.notifier)
                      .removePersonal(instrument),
                  icon: Icon(Icons.star, color: Colors.amber.shade700),
                ),
                onTap: () => _openDetail(context, instrument, state.candidates),
              ),
          SectionHeader(
            'Candidatas',
            description: 'Hasta cinco oportunidades del Universo de análisis.',
            action: Text('${state.candidates.length}/5'),
          ),
          if (state.candidates.isEmpty)
            _EmptyMessage(
              icon: Icons.auto_graph,
              message: state.isSyncing
                  ? 'Analizando el universo…'
                  : 'Actualiza el universo para calcular candidatas.',
            )
          else
            for (final candidate in state.candidates)
              InstrumentCard(
                instrument: candidate.instrument,
                quote: state.quotes[candidate.instrument.id],
                subtitle:
                    '#${candidate.rank} · ${candidate.evaluation.score.toStringAsFixed(0)} puntos',
                onTap: () => _openCandidate(context, candidate),
              ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: state.isSyncing
                ? null
                : ref.read(appControllerProvider.notifier).refreshAll,
            icon: state.isSyncing
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            label: Text(
              state.isSyncing
                  ? 'Actualizando ${state.syncCompleted}/${state.syncTotal}'
                  : 'Actualizar análisis completo',
            ),
          ),
        ],
      ),
    );
  }

  void _openDetail(
    BuildContext context,
    Instrument instrument,
    List<RankedCandidate> candidates,
  ) {
    final candidate = candidates
        .where((item) => item.instrument.id == instrument.id)
        .firstOrNull;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InstrumentDetailScreen(
          instrument: instrument,
          candidate: candidate,
        ),
      ),
    );
  }

  void _openCandidate(BuildContext context, RankedCandidate candidate) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InstrumentDetailScreen(
          instrument: candidate.instrument,
          candidate: candidate,
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final (label, icon, color) = switch (state.freshness) {
      DataFreshness.fresh => ('Datos al día', Icons.check_circle, Colors.green),
      DataFreshness.offline => ('Sin conexión', Icons.cloud_off, Colors.orange),
      DataFreshness.quotaExhausted => (
        'Cuota protegida',
        Icons.shield,
        Colors.orange,
      ),
      DataFreshness.error => (
        'Revisa la conexión',
        Icons.error_outline,
        Colors.red,
      ),
      DataFreshness.loading => (
        'Cargando',
        Icons.hourglass_top,
        Colors.blueGrey,
      ),
      DataFreshness.stale => (
        'Datos pendientes',
        Icons.schedule,
        Colors.orange,
      ),
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    repairMojibake(label),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    state.lastUpdated == null
                        ? 'Todavía no hay cotizaciones guardadas.'
                        : 'Última actualización: ${DateFormat('dd MMM, HH:mm').format(state.lastUpdated!.toLocal())}',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyMessage extends StatelessWidget {
  const _EmptyMessage({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 12),
          Expanded(child: Text(repairMojibake(message))),
        ],
      ),
    ),
  );
}
