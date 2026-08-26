import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../application/providers.dart';
import '../../domain/models.dart';
import '../widgets/section_header.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _twelveController = TextEditingController();
  final _dataBursatilController = TextEditingController();
  bool _savingTwelve = false;
  bool _savingDataBursatil = false;
  bool _showTokens = false;
  String? _twelveError;
  String? _dataBursatilError;

  @override
  void dispose() {
    _twelveController.dispose();
    _dataBursatilController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appControllerProvider);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
      children: [
        const SectionHeader(
          'Automatización',
          description:
              'Dos controles claros; puedes cambiarlos cuando quieras.',
        ),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Actualizar automáticamente'),
                subtitle: const Text(
                  'Revisa precios en mercado y datos diarios al cierre.',
                ),
                value: state.automaticRefreshEnabled,
                onChanged: ref
                    .read(appControllerProvider.notifier)
                    .setAutomaticRefreshEnabled,
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Notificar cambios importantes'),
                subtitle: const Text(
                  'Nuevas candidatas, salidas y riesgos relevantes.',
                ),
                value: state.notificationsEnabled,
                onChanged: _setNotifications,
              ),
              if (state.lastBackgroundRun != null) ...[
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.history),
                  title: const Text('Última revisión automática'),
                  subtitle: Text(
                    DateFormat(
                      'dd MMM yyyy, HH:mm',
                    ).format(state.lastBackgroundRun!.toLocal()),
                  ),
                ),
              ],
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(4, 8, 4, 0),
          child: Text(
            'Android revisa aproximadamente cada hora con conexión. El ahorro de batería puede retrasar la revisión.',
          ),
        ),
        const SectionHeader(
          'Proveedores',
          description:
              'Los tokens se validan antes de guardarse de forma segura.',
        ),
        _TokenField(
          label: 'Twelve Data · EE. UU.',
          controller: _twelveController,
          obscureText: !_showTokens,
          saving: _savingTwelve,
          error: _twelveError,
          configured: state.twelveDataConfigured,
          onSave: () => _save(MarketRegion.unitedStates),
          onClear: () => _clear(MarketRegion.unitedStates),
          onPaste: () => _paste(MarketRegion.unitedStates),
        ),
        const SizedBox(height: 12),
        _TokenField(
          label: 'DataBursátil · México',
          controller: _dataBursatilController,
          obscureText: !_showTokens,
          saving: _savingDataBursatil,
          error: _dataBursatilError,
          configured: state.dataBursatilConfigured,
          onSave: () => _save(MarketRegion.mexico),
          onClear: () => _clear(MarketRegion.mexico),
          onPaste: () => _paste(MarketRegion.mexico),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Mostrar tokens mientras escribo'),
          value: _showTokens,
          onChanged: (value) => setState(() => _showTokens = value),
        ),
        const SectionHeader(
          'Uso de datos',
          description:
              'La app se detiene antes de agotar las cuotas gratuitas.',
        ),
        _QuotaTile(
          title: 'Twelve Data',
          quota: state.quotas['twelve_data'],
          fallbackLimit: 600,
        ),
        _QuotaTile(
          title: 'DataBursátil',
          quota: state.quotas['data_bursatil'],
          fallbackLimit: 180000,
        ),
        const SizedBox(height: 24),
        Text(
          'Monitor de Acciones analiza datos con reglas reproducibles. No ejecuta operaciones ni ofrece recomendaciones financieras.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Future<void> _save(MarketRegion region) async {
    final isUs = region == MarketRegion.unitedStates;
    final controller = isUs ? _twelveController : _dataBursatilController;
    setState(() {
      if (isUs) {
        _savingTwelve = true;
        _twelveError = null;
      } else {
        _savingDataBursatil = true;
        _dataBursatilError = null;
      }
    });
    try {
      await ref
          .read(appControllerProvider.notifier)
          .saveCredential(region, controller.text);
      controller.clear();
    } on MarketDataException catch (error) {
      if (!mounted) return;
      setState(() {
        if (isUs) {
          _twelveError = error.message;
        } else {
          _dataBursatilError = error.message;
        }
      });
    } finally {
      if (mounted) {
        setState(() {
          _savingTwelve = false;
          _savingDataBursatil = false;
        });
      }
    }
  }

  Future<void> _clear(MarketRegion region) async {
    final controller = region == MarketRegion.unitedStates
        ? _twelveController
        : _dataBursatilController;
    controller.clear();
    await _save(region);
  }

  Future<void> _paste(MarketRegion region) async {
    final clipboard = await Clipboard.getData(Clipboard.kTextPlain);
    if (!mounted) return;
    final value = clipboard?.text?.trim() ?? '';
    if (value.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No hay texto en el portapapeles.')),
      );
      return;
    }
    final isUs = region == MarketRegion.unitedStates;
    final controller = isUs ? _twelveController : _dataBursatilController;
    controller
      ..text = value
      ..selection = TextSelection.collapsed(offset: value.length);
    setState(() {
      if (isUs) {
        _twelveError = null;
      } else {
        _dataBursatilError = null;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Token pegado. Pulsa “Validar y guardar”.')),
    );
  }

  Future<void> _setNotifications(bool value) async {
    var enabled = value;
    if (value) {
      enabled = await notificationService.requestPermission();
    }
    await ref
        .read(appControllerProvider.notifier)
        .setNotificationsEnabled(enabled);
    if (!mounted) return;
    if (!enabled && value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Android no concedió el permiso.')),
      );
    }
  }
}

class _TokenField extends StatelessWidget {
  const _TokenField({
    required this.label,
    required this.controller,
    required this.obscureText,
    required this.saving,
    required this.error,
    required this.configured,
    required this.onSave,
    required this.onClear,
    required this.onPaste,
  });

  final String label;
  final TextEditingController controller;
  final bool obscureText;
  final bool saving;
  final String? error;
  final bool configured;
  final VoidCallback onSave;
  final VoidCallback onClear;
  final VoidCallback onPaste;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextField(
        controller: controller,
        obscureText: obscureText,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(
          labelText: label,
          errorText: error,
          helperText: configured
              ? 'Token configurado. Escribe uno nuevo para reemplazarlo.'
              : 'Pendiente de configurar.',
          suffixIcon: configured
              ? const Icon(Icons.check_circle, color: Colors.green)
              : null,
        ),
      ),
      const SizedBox(height: 8),
      Align(
        alignment: Alignment.centerRight,
        child: Wrap(
          spacing: 8,
          children: [
            TextButton.icon(
              onPressed: saving ? null : onPaste,
              icon: const Icon(Icons.content_paste),
              label: const Text('Pegar token'),
            ),
            if (configured)
              TextButton(
                onPressed: saving ? null : onClear,
                child: const Text('Eliminar'),
              ),
            FilledButton.tonalIcon(
              onPressed: saving ? null : onSave,
              icon: saving
                  ? const SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.lock_outline),
              label: const Text('Validar y guardar'),
            ),
          ],
        ),
      ),
    ],
  );
}

class _QuotaTile extends StatelessWidget {
  const _QuotaTile({
    required this.title,
    required this.quota,
    required this.fallbackLimit,
  });

  final String title;
  final QuotaSnapshot? quota;
  final int fallbackLimit;

  @override
  Widget build(BuildContext context) {
    final consumed = quota?.consumed ?? 0;
    final limit = quota?.limit ?? fallbackLimit;
    final value = limit == 0 ? 0.0 : (consumed / limit).clamp(0.0, 1.0);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(title)),
                Text('$consumed / $limit'),
              ],
            ),
            const SizedBox(height: 9),
            LinearProgressIndicator(value: value),
          ],
        ),
      ),
    );
  }
}
