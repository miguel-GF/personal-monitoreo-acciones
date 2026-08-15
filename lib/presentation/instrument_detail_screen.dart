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
    final quote = ref.watch(appControllerProvider).quotes[instrument.id];
    return Scaffold(
      appBar: AppBar(title: Text(instrument.symbol)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(instrument.name, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text('${instrument.exchange} · ${instrument.currency}'),
          const SizedBox(height: 20),
          if (quote != null)
            _QuoteSummary(instrument: instrument, quote: quote),
          const SizedBox(height: 20),
          Text(
            'Últimos cierres',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 190,
            child: FutureBuilder<List<DailyBar>>(
              future: ref.read(databaseProvider).getBars(instrument.id),
              builder: (context, snapshot) {
                final bars = snapshot.data ?? const [];
                if (bars.isEmpty) {
                  return const Center(
                    child: Text('Actualiza para ver el historial.'),
                  );
                }
                final recent = bars.length > 90
                    ? bars.sublist(bars.length - 90)
                    : bars;
                return LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    lineTouchData: const LineTouchData(enabled: true),
                    lineBarsData: [
                      LineChartBarData(
                        spots: [
                          for (var index = 0; index < recent.length; index++)
                            FlSpot(index.toDouble(), recent[index].close),
                        ],
                        isCurved: true,
                        barWidth: 3,
                        color: Theme.of(context).colorScheme.primary,
                        dotData: const FlDotData(show: false),
                        belowBarData: BarAreaData(
                          show: true,
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.10),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          if (candidate != null) ...[
            const SizedBox(height: 24),
            Text(
              '${candidate!.evaluation.score.toStringAsFixed(0)} / 100',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const Text('Puntuación de swing balanced v1'),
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
              title: const Text('Ver cálculo'),
              children: [
                for (final component
                    in candidate!.evaluation.components.entries)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(component.key),
                    trailing: Text(component.value.toStringAsFixed(1)),
                  ),
              ],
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
                    NumberFormat.currency(
                      symbol: instrument.currency == 'MXN' ? r'$' : r'US$',
                    ).format(quote.price),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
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
              '${quote.source}\n${DateFormat('dd MMM · HH:mm').format(quote.asOf.toLocal())}${quote.isDelayed ? '\nDato retrasado' : ''}',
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
