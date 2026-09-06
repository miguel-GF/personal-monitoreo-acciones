import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers.dart';
import '../../domain/models.dart';
import '../text_utils.dart';
import '../instrument_detail_screen.dart';
import '../widgets/instrument_card.dart';
import '../widgets/section_header.dart';

class UniverseScreen extends ConsumerStatefulWidget {
  const UniverseScreen({super.key});

  @override
  ConsumerState<UniverseScreen> createState() => _UniverseScreenState();
}

class _UniverseScreenState extends ConsumerState<UniverseScreen> {
  final _searchController = TextEditingController();
  MarketRegion _region = MarketRegion.unitedStates;
  List<SymbolMatch> _remoteResults = const [];
  bool _searching = false;
  String? _error;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appControllerProvider);
    final normalized = _searchController.text.trim().toLowerCase();
    final visible = state.instruments
        .where((instrument) {
          return instrument.isActive &&
              instrument.region == _region &&
              (normalized.isEmpty ||
                  instrument.symbol.toLowerCase().contains(normalized) ||
                  instrument.name.toLowerCase().contains(normalized));
        })
        .toList(growable: false);
    final active = state.instruments
        .where((instrument) => instrument.isActive)
        .toList(growable: false);
    final regionCount = active
        .where((instrument) => instrument.region == _region)
        .length;
    final marketLabel = _region == MarketRegion.unitedStates
        ? 'EE. UU.'
        : 'México';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        const SectionHeader(
          'Agregar acciones',
          description:
              'Busca una acción y decide si quieres analizarla o darle seguimiento prioritario.',
        ),
        SegmentedButton<MarketRegion>(
          segments: const [
            ButtonSegment(
              value: MarketRegion.unitedStates,
              label: Text('EE. UU.'),
              icon: Icon(Icons.public),
            ),
            ButtonSegment(
              value: MarketRegion.mexico,
              label: Text('México'),
              icon: Icon(Icons.location_on_outlined),
            ),
          ],
          selected: {_region},
          onSelectionChanged: (value) {
            setState(() {
              _region = value.single;
              _remoteResults = const [];
              _error = null;
            });
          },
        ),
        const SizedBox(height: 10),
        const _TrackingGuide(),
        const SizedBox(height: 10),
        const SizedBox(height: 14),
        TextField(
          controller: _searchController,
          textInputAction: TextInputAction.search,
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _searchRemote(),
          decoration: InputDecoration(
            labelText: 'Buscar símbolo o empresa',
            helperText: _region == MarketRegion.unitedStates
                ? 'Ejemplos: MU · Micron, AVGO · Broadcom'
                : 'Ejemplos: NUN · Nu Holdings, WALMEX* · Walmart de México',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              tooltip: 'Buscar con el proveedor',
              onPressed: _searching ? null : _searchRemote,
              icon: _searching
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.arrow_forward),
            ),
          ),
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        if (_remoteResults.isNotEmpty) ...[
          const SizedBox(height: 18),
          Text(
            'Resultados del proveedor',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final match in _remoteResults.take(8))
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      match.symbol,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${match.name}\n${match.exchange} · ${match.currency}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    OverflowBar(
                      alignment: MainAxisAlignment.end,
                      spacing: 8,
                      overflowSpacing: 4,
                      overflowAlignment: OverflowBarAlignment.end,
                      children: [
                        OutlinedButton(
                          onPressed: () => _addToUniverse(match),
                          child: const Text('Analizar'),
                        ),
                        FilledButton.tonal(
                          onPressed: () => _addToPersonal(match),
                          child: const Text('Mis acciones'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
        const SizedBox(height: 22),
        SectionHeader(
          'Universo de análisis',
          description:
              'Acciones incluidas en el análisis. Puedes quitarlas o reemplazarlas.',
          action: Text(
            repairMojibake(
              '$regionCount en $marketLabel\n${active.length}/50 total',
            ),
            textAlign: TextAlign.end,
          ),
        ),
        if (visible.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text('No hay acciones que coincidan con la búsqueda.'),
          )
        else
          for (final instrument in visible)
            InstrumentCard(
              instrument: instrument,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: instrument.isPersonal
                        ? 'Quitar de Mis acciones'
                        : 'Agregar a Mis acciones',
                    onPressed: () => ref
                        .read(appControllerProvider.notifier)
                        .setPersonal(instrument, !instrument.isPersonal),
                    icon: Icon(
                      instrument.isPersonal ? Icons.star : Icons.star_border,
                      color: instrument.isPersonal
                          ? Colors.amber.shade700
                          : null,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Quitar del universo',
                    onPressed: () => ref
                        .read(appControllerProvider.notifier)
                        .removeInstrument(instrument),
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                ],
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      InstrumentDetailScreen(instrument: instrument),
                ),
              ),
            ),
      ],
    );
  }

  Future<void> _searchRemote() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;
    setState(() {
      _searching = true;
      _error = null;
    });
    try {
      final results = await ref
          .read(appControllerProvider.notifier)
          .search(query, _region);
      if (!mounted) return;
      setState(() => _remoteResults = results);
    } on MarketDataException catch (error) {
      if (!mounted) return;
      setState(() => _error = error.message);
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  Future<void> _addToUniverse(SymbolMatch match) async {
    try {
      await ref.read(appControllerProvider.notifier).addInstrument(match);
      if (mounted) setState(() => _remoteResults = const []);
    } on MarketDataException catch (error) {
      if (mounted) setState(() => _error = error.message);
    }
  }

  Future<void> _addToPersonal(SymbolMatch match) async {
    try {
      await ref
          .read(appControllerProvider.notifier)
          .addPersonalInstrument(match);
      if (mounted) setState(() => _remoteResults = const []);
    } on MarketDataException catch (error) {
      if (mounted) setState(() => _error = error.message);
    }
  }
}

class _TrackingGuide extends StatelessWidget {
  const _TrackingGuide();

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        children: const [
          _GuideRow(
            icon: Icons.auto_graph_outlined,
            title: 'Universo de análisis',
            description: 'Hasta 50 acciones que la estrategia revisa.',
            color: Colors.blue,
          ),
          Divider(height: 1),
          _GuideRow(
            icon: Icons.star_outline,
            title: 'Mis acciones',
            description: 'Hasta 5 acciones tuyas con seguimiento prioritario.',
            color: Colors.amber,
          ),
        ],
      ),
    ),
  );
}

class _GuideRow extends StatelessWidget {
  const _GuideRow({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    child: Row(
      children: [
        CircleAvatar(
          radius: 19,
          backgroundColor: color.withValues(alpha: 0.14),
          foregroundColor: color,
          child: Icon(icon, size: 21),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(description),
            ],
          ),
        ),
      ],
    ),
  );
}
