import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers.dart';
import '../../domain/models.dart';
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
          'Explorar acciones',
          description:
              'Busca por ticker o empresa y elige si va al Universo o a Mi lista.',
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
        Card(
          color: Theme.of(context).colorScheme.secondaryContainer,
          child: const Padding(
            padding: EdgeInsets.all(14),
            child: Text(
              'Primero busca una acción y pulsa Universo o Mi lista. Mi lista admite 5 acciones aparte de las 50 del universo.',
            ),
          ),
        ),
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
              child: ListTile(
                title: Text(match.symbol),
                subtitle: Text(
                  '${match.name}\n${match.exchange} · ${match.currency}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Wrap(
                  spacing: 4,
                  children: [
                    OutlinedButton(
                      onPressed: () => _addToUniverse(match),
                      child: const Text('Universo'),
                    ),
                    FilledButton.tonal(
                      onPressed: () => _addToPersonal(match),
                      child: const Text('Mi lista'),
                    ),
                  ],
                ),
              ),
            ),
        ],
        const SizedBox(height: 22),
        SectionHeader(
          'Tu universo',
          description:
              'Acciones incluidas en el análisis. Puedes quitarlas o reemplazarlas.',
          action: Text(
            '$regionCount en $marketLabel\n${active.length}/50 total',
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
                        ? 'Quitar de Mi lista'
                        : 'Agregar a Mi lista',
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
