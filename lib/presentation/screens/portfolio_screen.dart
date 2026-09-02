import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';

import '../../application/app_state.dart';
import '../../application/providers.dart';
import '../../domain/models.dart';
import '../../domain/portfolio.dart';
import '../../domain/strategy.dart';
import '../widgets/instrument_card.dart';
import '../widgets/section_header.dart';

class PortfolioScreen extends ConsumerWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    if (!state.initialized) {
      return const Center(child: CircularProgressIndicator());
    }
    final summaries = _summariesFor(state);
    final openPositions = summaries.where((item) => item.isOpen).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
      children: [
        _PortfolioIntro(
          onAdd: state.instruments.isEmpty
              ? null
              : () => _openTransactionDialog(context, ref),
          onExport: () => _exportBackup(context, ref),
          onImport: () => _importBackup(context, ref),
        ),
        const SizedBox(height: 12),
        if (summaries.isNotEmpty) _PortfolioTotals(summaries: summaries),
        const SectionHeader(
          'Posiciones abiertas',
          description:
              'Costo promedio, cotización actual y resultado antes de impuestos.',
        ),
        if (openPositions.isEmpty)
          const _PortfolioEmpty()
        else
          for (final summary in openPositions)
            _PositionCard(
              summary: summary,
              quote: state.quotes[summary.instrument.id],
              candidate: state.candidates
                  .where((item) => item.instrument.id == summary.instrument.id)
                  .firstOrNull,
              alert: state.positionAlerts[summary.instrument.id],
              onAlert: () => _openAlertDialog(
                context,
                ref,
                summary.instrument,
                state.positionAlerts[summary.instrument.id],
              ),
              onTap: () => _openTransactionDialog(
                context,
                ref,
                instrumentId: summary.instrument.id,
              ),
            ),
        const SectionHeader(
          'Historial de movimientos',
          description: 'Cada compra y venta queda editable y auditable.',
        ),
        if (state.transactions.isEmpty)
          const _PortfolioEmpty(
            icon: Icons.receipt_long_outlined,
            message: 'Aún no registras compras o ventas.',
          )
        else
          for (final transaction in state.transactions)
            _TransactionTile(
              transaction: transaction,
              instrument: state.instruments
                  .where((item) => item.id == transaction.instrumentId)
                  .firstOrNull,
              onEdit: () =>
                  _openTransactionDialog(context, ref, existing: transaction),
              onDelete: () => _confirmDelete(context, ref, transaction),
            ),
        if (state.instruments.isEmpty)
          const _PortfolioEmpty(
            icon: Icons.search_off,
            message: 'Agrega primero una acción desde Universo.',
          ),
        const SizedBox(height: 8),
        Text(
          'Las ganancias no consideran impuestos ni una comisión futura de venta. MXN y USD se muestran por separado.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Future<void> _openTransactionDialog(
    BuildContext context,
    WidgetRef ref, {
    PortfolioTransaction? existing,
    String? instrumentId,
  }) async {
    final state = ref.read(appControllerProvider);
    final instruments = state.instruments
        .where(
          (item) =>
              item.isActive ||
              item.isPersonal ||
              item.id == existing?.instrumentId ||
              item.id == instrumentId,
        )
        .toList(growable: false);
    if (instruments.isEmpty) return;
    final transaction = await showDialog<PortfolioTransaction>(
      context: context,
      builder: (_) => _TransactionDialog(
        instruments: instruments,
        existing: existing,
        initialInstrumentId: instrumentId,
      ),
    );
    if (transaction == null || !context.mounted) return;
    try {
      await ref
          .read(appControllerProvider.notifier)
          .savePortfolioTransaction(transaction);
    } on MarketDataException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    }
  }

  Future<void> _openAlertDialog(
    BuildContext context,
    WidgetRef ref,
    Instrument instrument,
    PositionAlertSettings? existing,
  ) async {
    final settings = await showDialog<PositionAlertSettings>(
      context: context,
      builder: (_) => _AlertDialog(instrument: instrument, existing: existing),
    );
    if (settings == null || !context.mounted) return;
    try {
      await ref
          .read(appControllerProvider.notifier)
          .savePositionAlertSettings(settings);
    } on MarketDataException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    PortfolioTransaction transaction,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Eliminar movimiento'),
        content: const Text(
          'Se recalculará la posición. Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await ref
          .read(appControllerProvider.notifier)
          .deletePortfolioTransaction(transaction.id);
    } on MarketDataException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    }
  }

  Future<void> _exportBackup(BuildContext context, WidgetRef ref) async {
    try {
      final source = await ref
          .read(appControllerProvider.notifier)
          .exportPersonalBackup();
      final directory = await getApplicationDocumentsDirectory();
      final stamp = DateFormat('yyyyMMdd-HHmm').format(DateTime.now());
      final file = File('${directory.path}/respaldo-portafolio-$stamp.json');
      await file.writeAsString(source);
      if (!context.mounted) return;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: 'Respaldo de mi portafolio',
        ),
      );
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo crear el respaldo.')),
        );
      }
    }
  }

  Future<void> _importBackup(BuildContext context, WidgetRef ref) async {
    try {
      final picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
      if (picked == null) return;
      final source = utf8.decode(await picked.readAsBytes());
      if (!context.mounted) return;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Restaurar respaldo'),
          content: const Text(
            'Esto reemplazará tus movimientos y alertas actuales. Las acciones del universo se conservarán.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Restaurar'),
            ),
          ],
        ),
      );
      if (confirmed != true || !context.mounted) return;
      await ref
          .read(appControllerProvider.notifier)
          .importPersonalBackup(source);
    } on MarketDataException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('El archivo no pudo restaurarse.')),
        );
      }
    }
  }
}

class _PortfolioIntro extends StatelessWidget {
  const _PortfolioIntro({
    required this.onAdd,
    required this.onExport,
    required this.onImport,
  });

  final VoidCallback? onAdd;
  final VoidCallback onExport;
  final VoidCallback onImport;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tu dinero, tus datos',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 5),
          const Text(
            'Registra movimientos reales o simulados para entender qué cambió en cada posición.',
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add_card),
              label: const Text('Registrar movimiento'),
            ),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 4,
            children: [
              TextButton.icon(
                onPressed: onExport,
                icon: const Icon(Icons.ios_share),
                label: const Text('Crear respaldo'),
              ),
              TextButton.icon(
                onPressed: onImport,
                icon: const Icon(Icons.restore),
                label: const Text('Restaurar'),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class _PortfolioTotals extends StatelessWidget {
  const _PortfolioTotals({required this.summaries});

  final List<PositionSummary> summaries;

  @override
  Widget build(BuildContext context) {
    final currencies = summaries.map((item) => item.currency).toSet().toList()
      ..sort();
    return Column(
      children: [
        for (final currency in currencies)
          _CurrencyTotal(
            currency: currency,
            summaries: summaries
                .where((item) => item.currency == currency)
                .toList(growable: false),
          ),
      ],
    );
  }
}

class _CurrencyTotal extends StatelessWidget {
  const _CurrencyTotal({required this.currency, required this.summaries});

  final String currency;
  final List<PositionSummary> summaries;

  @override
  Widget build(BuildContext context) {
    final openCost = summaries.fold<double>(
      0,
      (sum, item) => sum + (item.isOpen ? item.costBasis : 0),
    );
    final marketValue = summaries.fold<double>(
      0,
      (sum, item) => sum + (item.marketValue ?? 0),
    );
    final sellNow = summaries.fold<double>(
      0,
      (sum, item) => sum + (item.sellNowProfit ?? 0),
    );
    final realized = summaries.fold<double>(
      0,
      (sum, item) => sum + item.realizedProfit,
    );
    final formatter = _money(currency);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  currency,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  '${summaries.where((item) => item.isOpen).length} abiertas',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _Metric(
                    label: 'Capital abierto',
                    value: formatter.format(openCost),
                  ),
                ),
                Expanded(
                  child: _Metric(
                    label: 'Valor actual',
                    value: formatter.format(marketValue),
                  ),
                ),
              ],
            ),
            const Divider(height: 22),
            Row(
              children: [
                Expanded(
                  child: _Metric(
                    label: 'Si vendieras ahora',
                    value: formatter.format(sellNow),
                    valueColor: _resultColor(context, sellNow),
                  ),
                ),
                Expanded(
                  child: _Metric(
                    label: 'Realizado',
                    value: formatter.format(realized),
                    valueColor: _resultColor(context, realized),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: Theme.of(context).textTheme.labelMedium),
      const SizedBox(height: 3),
      Text(
        value,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: valueColor,
        ),
      ),
    ],
  );
}

class _PositionCard extends StatelessWidget {
  const _PositionCard({
    required this.summary,
    required this.quote,
    required this.candidate,
    required this.alert,
    required this.onAlert,
    required this.onTap,
  });

  final PositionSummary summary;
  final Quote? quote;
  final RankedCandidate? candidate;
  final PositionAlertSettings? alert;
  final VoidCallback onAlert;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final result = summary.sellNowProfit;
    final resultColor = _resultColor(context, result ?? 0);
    final quantity = _compactNumber(summary.openQuantity);
    final cost = _money(summary.currency).format(summary.averageUnitCost);
    final alertText = alert == null
        ? 'Sin niveles configurados'
        : [
            if (alert!.targetPrice != null)
              'Objetivo ${_money(summary.currency).format(alert!.targetPrice)}',
            if (alert!.invalidationPrice != null)
              'Invalidación ${_money(summary.currency).format(alert!.invalidationPrice)}',
          ].join(' · ');
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: InstrumentCard(
                      instrument: summary.instrument,
                      quote: quote,
                      subtitle: '$quantity títulos · Costo promedio $cost',
                      onTap: null,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Configurar alertas',
                    onPressed: onAlert,
                    icon: Icon(
                      alert == null
                          ? Icons.notifications_none
                          : Icons.notifications_active,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 0, 8, 0),
                child: Row(
                  children: [
                    Icon(
                      result == null
                          ? Icons.help_outline
                          : result >= 0
                          ? Icons.trending_up
                          : Icons.trending_down,
                      size: 18,
                      color: result == null ? null : resultColor,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        result == null
                            ? 'Sin cotización actual'
                            : 'Si vendieras ahora: ${_money(summary.currency).format(result)}',
                        style: TextStyle(
                          color: result == null ? null : resultColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: onAlert,
                      child: Text(
                        alertText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 4, 8, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.analytics_outlined, size: 18),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        candidate == null
                            ? 'Señal de estrategia: revisa Candidatas para ver el análisis vigente.'
                            : 'Señal vigente (${candidate!.evaluation.score.toStringAsFixed(0)} puntos): ${candidate!.evaluation.favorableReasons.firstOrNull ?? 'cumple parte de los criterios configurados.'}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({
    required this.transaction,
    required this.instrument,
    required this.onEdit,
    required this.onDelete,
  });

  final PortfolioTransaction transaction;
  final Instrument? instrument;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final buy = transaction.isBuy;
    final color = buy
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.tertiary;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.14),
          foregroundColor: color,
          child: Icon(buy ? Icons.add : Icons.remove),
        ),
        title: Text(
          '${buy ? 'Compra' : 'Venta'} · ${instrument?.symbol ?? transaction.instrumentId}',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '${DateFormat('dd MMM yyyy').format(transaction.executedAt.toLocal())} · ${_compactNumber(transaction.quantity)} títulos · ${_money(transaction.currency).format(transaction.unitPrice)} · Monto ${_money(transaction.currency).format(transaction.amount)}',
        ),
        isThreeLine: transaction.note?.isNotEmpty == true,
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') onEdit();
            if (value == 'delete') onDelete();
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'edit', child: Text('Editar')),
            PopupMenuItem(value: 'delete', child: Text('Eliminar')),
          ],
        ),
      ),
    );
  }
}

class _PortfolioEmpty extends StatelessWidget {
  const _PortfolioEmpty({
    this.icon = Icons.account_balance_wallet_outlined,
    this.message =
        'Registra tu primera compra para empezar a medir tu posición.',
  });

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
          Expanded(child: Text(message)),
        ],
      ),
    ),
  );
}

class _TransactionDialog extends StatefulWidget {
  const _TransactionDialog({
    required this.instruments,
    this.existing,
    this.initialInstrumentId,
  });

  final List<Instrument> instruments;
  final PortfolioTransaction? existing;
  final String? initialInstrumentId;

  @override
  State<_TransactionDialog> createState() => _TransactionDialogState();
}

class _TransactionDialogState extends State<_TransactionDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _instrumentId;
  late PortfolioTransactionType _type;
  late DateTime _date;
  late final TextEditingController _quantityController;
  late final TextEditingController _priceController;
  late final TextEditingController _commissionController;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _instrumentId =
        existing?.instrumentId ??
        widget.initialInstrumentId ??
        widget.instruments.first.id;
    _type = existing?.type ?? PortfolioTransactionType.buy;
    _date = existing?.executedAt.toLocal() ?? DateTime.now();
    _quantityController = TextEditingController(
      text: existing == null ? '' : _compactNumber(existing.quantity),
    );
    _priceController = TextEditingController(
      text: existing == null ? '' : _compactNumber(existing.unitPrice),
    );
    _commissionController = TextEditingController(
      text: existing == null ? '0' : _compactNumber(existing.commission),
    );
    _noteController = TextEditingController(text: existing?.note ?? '');
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _priceController.dispose();
    _commissionController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(
      widget.existing == null ? 'Registrar movimiento' : 'Editar movimiento',
    ),
    content: Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _instrumentId,
              decoration: const InputDecoration(labelText: 'Acción'),
              items: [
                for (final instrument in widget.instruments)
                  DropdownMenuItem(
                    value: instrument.id,
                    child: Text(
                      '${instrument.symbol} · ${instrument.currency}',
                    ),
                  ),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _instrumentId = value);
              },
            ),
            const SizedBox(height: 10),
            SegmentedButton<PortfolioTransactionType>(
              segments: const [
                ButtonSegment(
                  value: PortfolioTransactionType.buy,
                  label: Text('Compra'),
                  icon: Icon(Icons.add),
                ),
                ButtonSegment(
                  value: PortfolioTransactionType.sell,
                  label: Text('Venta'),
                  icon: Icon(Icons.remove),
                ),
              ],
              selected: {_type},
              onSelectionChanged: (value) =>
                  setState(() => _type = value.first),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _quantityController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Cantidad de títulos',
                hintText: 'Ej. 2.5',
              ),
              validator: _positiveNumber,
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Monto bruto = cantidad × precio unitario.'),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Precio unitario'),
              validator: _positiveNumber,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _commissionController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Comisión (opcional)',
              ),
              validator: (value) {
                final parsed = _parseNumber(value);
                return parsed != null && parsed >= 0
                    ? null
                    : 'Usa cero o un número positivo';
              },
            ),
            const SizedBox(height: 4),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event),
              title: const Text('Fecha de ejecución'),
              subtitle: Text(DateFormat('dd MMMM yyyy').format(_date)),
              onTap: _pickDate,
            ),
            TextFormField(
              controller: _noteController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Nota (opcional)',
                hintText: 'Ej. compra inicial',
              ),
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancelar'),
      ),
      FilledButton(onPressed: _save, child: const Text('Guardar')),
    ],
  );

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDate: _date.isAfter(DateTime.now()) ? DateTime.now() : _date,
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final instrument = widget.instruments.firstWhere(
      (item) => item.id == _instrumentId,
    );
    Navigator.pop(
      context,
      PortfolioTransaction(
        id: widget.existing?.id ?? const Uuid().v4(),
        instrumentId: instrument.id,
        type: _type,
        executedAt: DateTime.utc(_date.year, _date.month, _date.day),
        quantity: _parseNumber(_quantityController.text)!,
        unitPrice: _parseNumber(_priceController.text)!,
        currency: instrument.currency,
        commission: _parseNumber(_commissionController.text)!,
        note: _noteController.text.trim().isEmpty
            ? null
            : _noteController.text.trim(),
      ),
    );
  }
}

class _AlertDialog extends StatefulWidget {
  const _AlertDialog({required this.instrument, required this.existing});

  final Instrument instrument;
  final PositionAlertSettings? existing;

  @override
  State<_AlertDialog> createState() => _AlertDialogState();
}

class _AlertDialogState extends State<_AlertDialog> {
  late final TextEditingController _targetController;
  late final TextEditingController _invalidationController;
  String? _error;

  @override
  void initState() {
    super.initState();
    _targetController = TextEditingController(
      text: widget.existing?.targetPrice == null
          ? ''
          : _compactNumber(widget.existing!.targetPrice!),
    );
    _invalidationController = TextEditingController(
      text: widget.existing?.invalidationPrice == null
          ? ''
          : _compactNumber(widget.existing!.invalidationPrice!),
    );
  }

  @override
  void dispose() {
    _targetController.dispose();
    _invalidationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text('Alertas · ${widget.instrument.symbol}'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Recibirás un aviso cuando la cotización alcance estos niveles. No son recomendaciones de compra o venta.',
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _targetController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'Precio objetivo (${widget.instrument.currency})',
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _invalidationController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'Nivel de invalidación (${widget.instrument.currency})',
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancelar'),
      ),
      FilledButton(
        onPressed: () {
          final target = _nullableNumber(_targetController.text);
          final invalidation = _nullableNumber(_invalidationController.text);
          if ((_targetController.text.trim().isNotEmpty && target == null) ||
              (_invalidationController.text.trim().isNotEmpty &&
                  invalidation == null)) {
            setState(() => _error = 'Usa precios numéricos válidos.');
            return;
          }
          Navigator.pop(
            context,
            PositionAlertSettings(
              instrumentId: widget.instrument.id,
              targetPrice: target,
              invalidationPrice: invalidation,
              updatedAt: DateTime.now().toUtc(),
            ),
          );
        },
        child: const Text('Guardar'),
      ),
    ],
  );
}

List<PositionSummary> _summariesFor(AppState state) {
  final instruments = {
    for (final instrument in state.instruments) instrument.id: instrument,
  };
  final grouped = <String, List<PortfolioTransaction>>{};
  for (final transaction in state.transactions) {
    grouped.putIfAbsent(transaction.instrumentId, () => []).add(transaction);
  }
  final summaries = <PositionSummary>[];
  for (final entry in grouped.entries) {
    final instrument = instruments[entry.key];
    if (instrument == null) continue;
    summaries.add(
      PortfolioCalculator.summarize(
        instrument: instrument,
        transactions: entry.value,
        quote: state.quotes[instrument.id],
      ),
    );
  }
  summaries.sort(
    (left, right) => left.instrument.symbol.compareTo(right.instrument.symbol),
  );
  return summaries;
}

NumberFormat _money(String currency) => NumberFormat.currency(
  symbol: currency == 'MXN' ? r'$' : r'US$',
  decimalDigits: 2,
);

Color _resultColor(BuildContext context, double value) => value >= 0
    ? Theme.of(context).colorScheme.primary
    : Theme.of(context).colorScheme.error;

String _compactNumber(double value) {
  if (value == value.roundToDouble()) return value.toStringAsFixed(0);
  return value.toStringAsFixed(6).replaceFirst(RegExp(r'0+$'), '');
}

double? _parseNumber(String? value) {
  final normalized = value?.trim().replaceAll(',', '.');
  return double.tryParse(normalized ?? '');
}

double? _nullableNumber(String value) {
  if (value.trim().isEmpty) return null;
  return _parseNumber(value);
}

String? _positiveNumber(String? value) {
  final parsed = _parseNumber(value);
  return parsed != null && parsed > 0 ? null : 'Usa un número mayor que cero';
}
