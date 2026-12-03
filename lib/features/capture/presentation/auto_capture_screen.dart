import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../l10n/app_localizations.dart';
import '../data/notification_capture_service.dart';
import 'cubit/capture_settings_cubit.dart';
import 'cubit/new_payments_cubit.dart';
import 'new_payments_list.dart';
import 'widgets/android_permission_card.dart';
import 'widgets/ios_capture_settings.dart';
import 'widgets/setup_entry_card.dart';

/// «Автозахват»: Android — доступ к уведомлениям, iOS — настройка
/// автоматизации «Команд». Ниже — «Новые оплаты» и «Мои места».
class AutoCaptureScreen extends StatefulWidget {
  const AutoCaptureScreen({super.key});

  static const String setupPath = '/settings/capture/setup';
  static const String placesPath = '/settings/capture/places';

  @override
  State<AutoCaptureScreen> createState() => _AutoCaptureScreenState();
}

class _AutoCaptureScreenState extends State<AutoCaptureScreen> {
  final NotificationCaptureService _capture =
      getIt<NotificationCaptureService>();
  bool _enabled = false;

  bool get _isAndroid => _capture.isSupported;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final bool enabled = await _capture.isEnabled();
    if (!mounted) return;
    setState(() => _enabled = enabled);
  }

  /// Перед системным диалогом обязательно показываем, что именно мы читаем и
  /// куда это уходит (prominent disclosure — требование Google Play для
  /// доступа к уведомлениям).
  Future<void> _enable() async {
    final AppLocalizations l = AppLocalizations.of(context);
    final bool accepted =
        await showDialog<bool>(
          context: context,
          builder: (BuildContext ctx) => AlertDialog(
            title: Text(l.acDisclosureTitle),
            content: SingleChildScrollView(child: Text(l.acDisclosureBody)),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(l.acDisclosureDecline),
              ),
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(l.acDisclosureAccept),
              ),
            ],
          ),
        ) ??
        false;
    if (!accepted) return;

    await _capture.requestPermission();
    _capture.start();
    final bool enabled = await _capture.isEnabled();
    if (!mounted) return;
    setState(() => _enabled = enabled);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<NewPaymentsCubit>(
          create: (_) => getIt<NewPaymentsCubit>(),
        ),
        BlocProvider<CaptureSettingsCubit>(
          create: (_) => getIt<CaptureSettingsCubit>(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: Text(l.acTitle)),
        body: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: <Widget>[
            _topCard(l),
            const NewPaymentsList(),
            const SizedBox(height: 16),
            if (!_isAndroid) _SectionTitle(text: l.acIosSection),
            ListTile(
              leading: const Icon(Icons.place_outlined),
              title: Text(l.acPlaces),
              subtitle: Text(l.acPlacesSubtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go(AutoCaptureScreen.placesPath),
            ),
            if (!_isAndroid) const IosCaptureSettings(),
          ],
        ),
      ),
    );
  }

  Widget _topCard(AppLocalizations l) {
    if (_isAndroid) {
      return AndroidPermissionCard(enabled: _enabled, onEnable: _enable);
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: SetupEntryCard(
        icon: Icons.auto_awesome,
        title: l.acSetupTitle,
        subtitle: l.acSetupSubtitle,
        onTap: () => context.go(AutoCaptureScreen.setupPath),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
