import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../application/providers.dart';
import '../domain/models.dart';
import '../domain/strategy.dart';

class InstrumentDetailScreen extends ConsumerWidget {
  const InstrumentDetailScreen({
    required this.instrument,
    this.candidate,
    super.key,
  });

  final Instrument instrument;
  final RankedCandidate? candidate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(instrument.symbol),
        actions: [
          IconButton(
            tooltip: 'Actualizar historial',
            onPressed: state.isSyncing
                ? null
                : () => ref
                      .read(appControllerProvider.notifier)
                      .refreshInstrumentHistory(instrument),
            icon: state.isSyncing
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(instrument.name, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text('${instrument.exchange} · ${instrument.currency}'),
          const SizedBox(height: 20),
          if (state.quotes[instrument.id] case final quote?)
            _QuoteSummary(instrument: instrument, quote: quote),
          const SizedBox(height: 20),
          Text(
            'Historial de precio',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Cada punto es el cierre de una sesión. Se muestran hasta 90 sesiones recientes (aprox. 4 meses bursátiles); no es una gráfica intradía.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
              child: FutureBuilder<List<DailyBar>>(
                future: ref.read(databaseProvider).getBars(instrument.id),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const SizedBox(
                      height: 180,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  if (snapshot.hasError) {
                    return const SizedBox(
                      height: 120,
                      child: Center(
                        child: Text('No se pudo leer el historial guardado.'),
                      ),
                    );
                  }
                  final bars = snapshot.data ?? const [];
                  if (bars.isEmpty) {
                    return const SizedBox(
                      height: 120,
                      child: Center(
                        child: Text(
                          'Aún no hay cierres guardados. Actualiza el análisis para cargar el historial.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }
                  final recent = bars.length > 90
                      ? bars.sublist(bars.length - 90)
                      : bars;
                  return _PriceHistoryChart(
                    instrument: instrument,
                    bars: recent,
                  );
                },
              ),
            ),
          ),
          if (candidate != null) ...[
            const SizedBox(height: 24),
            Text(
              'Señal del análisis',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'La puntuación resume qué tanto coincide con la estrategia actual (0–100). No predice el precio ni indica comprar.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            Text(
              '${candidate!.evaluation.score.toStringAsFixed(0)} / 100',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const Text('Coincidencia con Swing Balanced v1'),
            const SizedBox(height: 24),
            _ReasonList(
              title: 'Lo favorable',
              icon: Icons.check_circle_outline,
              items: candidate!.evaluation.favorableReasons,
            ),
            const SizedBox(height: 18),
            _ReasonList(
              title: 'Riesgos a vigilar',
              icon: Icons.warning_amber_rounded,
              items: candidate!.evaluation.risks,
            ),
            const SizedBox(height: 12),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: const Text('Ver cómo se calculó'),
              subtitle: const Text('Puntos aportados por cada aspecto'),
              children: [
                for (final component
                    in candidate!.evaluation.components.entries)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(_componentLabel(component.key)),
                    trailing: Text(
                      '${component.value.toStringAsFixed(1)} / ${_componentMax(component.key)} pts',
                    ),
                  ),
              ],
            ),
          ] else ...[
            const SizedBox(height: 24),
            _InfoNote(
              title: '¿Qué significa esta vista?',
              text:
                  'Aquí puedes revisar el precio y su historial. La puntuación solo aparece cuando el análisis selecciona la acción como candidata.',
            ),
          ],
          const SizedBox(height: 24),
          Text(
            'Información para monitoreo personal; no constituye una recomendación financiera.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _QuoteSummary extends StatelessWidget {
  const _QuoteSummary({required this.instrument, required this.quote});

  final Instrument instrument;
  final Quote quote;

  @override
  Widget build(BuildContext context) {
    final positive = quote.changePercent >= 0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Precio más reciente',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    NumberFormat.currency(
                      symbol: instrument.currency == 'MXN' ? r'$' : r'US$',
                    ).format(quote.price),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Variación vs. cierre anterior',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    '${positive ? '+' : ''}${quote.changePercent.toStringAsFixed(2)} %',
                    style: TextStyle(
                      color: positive
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.error,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              'Fuente: ${quote.source}\nActualizado: ${DateFormat('dd MMM · HH:mm').format(quote.asOf.toLocal())}${quote.isDelayed ? '\nDato retrasado' : ''}',
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReasonList extends StatelessWidget {
  const _ReasonList({
    required this.title,
    required this.icon,
    required this.items,
  });

  final String title;
  final IconData icon;
  final List<String> items;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 8),
      if (items.isEmpty) const Text('Sin riesgos destacados por ahora.'),
      for (final item in items)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20),
              const SizedBox(width: 9),
              Expanded(child: Text(item)),
            ],
          ),
        ),
    ],
  );
}

class _PriceHistoryChart extends StatelessWidget {
  const _PriceHistoryChart({required this.instrument, required this.bars});

  final Instrument instrument;
  final List<DailyBar> bars;

  @override
  Widget build(BuildContext context) {
    final prices = bars.map((bar) => bar.close).toList(growable: false);
    final minPrice = prices.reduce((a, b) => a < b ? a : b);
    final maxPrice = prices.reduce((a, b) => a > b ? a : b);
    final periodChange = prices.first == 0
        ? 0.0
        : ((prices.last / prices.first) - 1) * 100;
    final money = NumberFormat.currency(
      symbol: instrument.currency == 'MXN' ? r'$' : r'US$',
    );
    final dates = DateFormat('dd MMM');
    final tooltipDate = DateFormat('dd MMM yyyy');
    final color = Theme.of(context).colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${bars.length} cierres diarios',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            Flexible(
              child: Text(
                '${dates.format(bars.first.date.toLocal())} – ${dates.format(bars.last.date.toLocal())}',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Último cierre: ${tooltipDate.format(bars.last.date.toLocal())}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                'Rango: ${money.format(minPrice)} – ${money.format(maxPrice)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            Text(
              'Periodo: ${periodChange >= 0 ? '+' : ''}${periodChange.toStringAsFixed(1)} %',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: periodChange >= 0
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.error,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 160,
          child: LineChart(
            LineChartData(
              minX: 0,
              maxX: bars.length > 1 ? (bars.length - 1).toDouble() : 1,
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineTouchData: LineTouchData(
                enabled: true,
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) => color,
                  fitInsideHorizontally: true,
                  fitInsideVertically: true,
                  getTooltipItems: (spots) => spots
                      .map(
                        (spot) => LineTooltipItem(
                          '${tooltipDate.format(bars[spot.x.round()].date.toLocal())}\n${money.format(spot.y)}',
                          TextStyle(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: [
                    for (var index = 0; index < bars.length; index++)
                      FlSpot(index.toDouble(), bars[index].close),
                  ],
                  isCurved: true,
                  barWidth: 3,
                  color: color,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    color: color.withValues(alpha: 0.10),
                  ),
                ),
              ],
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Más antiguo', style: Theme.of(context).textTheme.bodySmall),
            Text('Más reciente', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Toca la línea para ver el precio y la fecha de un cierre.',
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _InfoNote extends StatelessWidget {
  const _InfoNote({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(text),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

String _componentLabel(String key) => switch (key) {
  'Tendencia' => 'Tendencia del precio',
  'Momentum' => 'Impulso reciente',
  'Participacion' => 'Actividad negociada',
  'Riesgo' => 'Riesgo reciente',
  'Posicion tecnica' => 'Posición del precio',
  _ => key,
};

String _componentMax(String key) => switch (key) {
  'Tendencia' => '30',
  'Momentum' => '25',
  'Participacion' => '15',
  'Riesgo' => '15',
  'Posicion tecnica' => '15',
  _ => '?',
};
