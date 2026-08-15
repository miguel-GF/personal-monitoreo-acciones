import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers.dart';
import '../../domain/models.dart';
import '../instrument_detail_screen.dart';
import '../widgets/instrument_card.dart';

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

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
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
        const SizedBox(height: 14),
        TextField(
          controller: _searchController,
          textInputAction: TextInputAction.search,
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _searchRemote(),
          decoration: InputDecoration(
            labelText: 'Buscar símbolo o empresa',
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
                  match.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: FilledButton.tonalIcon(
                  onPressed: () => _add(match),
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar'),
                ),
              ),
            ),
        ],
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: Text(
                'Tu universo',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            Text(
              '${state.instruments.where((item) => item.isActive).length}/50',
            ),
          ],
        ),
        const SizedBox(height: 10),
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

  Future<void> _add(SymbolMatch match) async {
    try {
      await ref.read(appControllerProvider.notifier).addInstrument(match);
      if (mounted) setState(() => _remoteResults = const []);
    } on MarketDataException catch (error) {
      if (mounted) setState(() => _error = error.message);
    }
  }
}
