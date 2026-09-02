import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/models.dart';
import '../text_utils.dart';

class InstrumentCard extends StatelessWidget {
  const InstrumentCard({
    required this.instrument,
    this.quote,
    this.trailing,
    this.subtitle,
    this.onTap,
    super.key,
  });

  final Instrument instrument;
  final Quote? quote;
  final Widget? trailing;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final quote = this.quote;
    final positive = (quote?.changePercent ?? 0) >= 0;
    final changeColor = positive ? colorScheme.primary : colorScheme.error;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                foregroundColor: colorScheme.onPrimaryContainer,
                child: Text(
                  instrument.symbol.substring(
                    0,
                    instrument.symbol.length.clamp(1, 2),
                  ),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      instrument.symbol,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      repairMojibake(instrument.name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle ??
                          '${instrument.exchange} · ${instrument.currency}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              if (quote != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      NumberFormat.currency(
                        symbol: instrument.currency == 'MXN' ? r'$' : r'US$',
                        decimalDigits: 2,
                      ).format(quote.price),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      '${positive ? '+' : ''}${quote.changePercent.toStringAsFixed(2)} %',
                      style: TextStyle(
                        color: changeColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              if (trailing != null) ...[const SizedBox(width: 8), trailing!],
              if (onTap != null) const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
