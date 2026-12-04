import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

import '../../../core/theme/app_skin.dart';
import '../../categories/domain/categories_repository.dart';
import '../../merchant_rules/domain/merchant_rules_repository.dart';
import '../domain/build_capture_snapshot.dart';
import '../domain/capture_settings_repository.dart';
import '../domain/captured_payment.dart';
import '../domain/save_captured_payment.dart';
import 'capture_inbox_source.dart';
import 'capture_snapshot_writer.dart';

/// Обмен с iOS-автозаписью (Swift App Intents).
///
/// При старте и при возврате в приложение забирает «входящие» через
/// [SaveCapturedPayment] и обновляет снимок для Swift. Снимок также
/// перезаписывается при изменении категорий, правил, языка, темы, стиля и
/// настроек.
/// На других платформах [start] — no-op.
@lazySingleton
class IosCaptureSync {
  IosCaptureSync(
    this._inbox,
    this._save,
    this._buildSnapshot,
    this._writer,
    this._categories,
    this._rules,
    this._settings,
  );

  final CaptureInboxSource _inbox;
  final SaveCapturedPayment _save;
  final BuildCaptureSnapshot _buildSnapshot;
  final CaptureSnapshotWriter _writer;
  final CategoriesRepository _categories;
  final MerchantRulesRepository _rules;
  final CaptureSettingsRepository _settings;

  final List<StreamSubscription<Object?>> _subscriptions =
      <StreamSubscription<Object?>>[];
  AppLifecycleListener? _lifecycle;
  bool _started = false;
  bool _refreshQueued = false;
  String? _lang;
  String _theme = 'system';
  AppSkin _skin = AppSkin.fallback;

  /// Задачи (разбор входящих, запись снимка) выполняются строго по очереди.
  Future<void> _queue = Future<void>.value();

  bool get isSupported => !kIsWeb && Platform.isIOS;

  /// Завершится, когда очередь задач опустеет.
  Future<void> get idle => _queue;

  void start() {
    if (!isSupported || _started) return;
    _started = true;
    _lifecycle = AppLifecycleListener(onResume: syncNow);
    _subscriptions.addAll(<StreamSubscription<Object?>>[
      _categories.watchCategories().listen((_) => refreshSnapshot()),
      _rules.watchRules().listen((_) => refreshSnapshot()),
      _settings.watch().listen((_) => refreshSnapshot()),
    ]);
    syncNow();
  }

  /// Действующий язык интерфейса (`kk` / `ru`) — идёт в снимок как `lang`.
  void updateLanguage(String languageCode) {
    if (languageCode == _lang) return;
    _lang = languageCode;
    if (_started) refreshSnapshot();
  }

  /// Тема Aqsha (`ThemeMode.name`: system / light / dark) — для окошка.
  void updateTheme(String mode) {
    if (mode == _theme) return;
    _theme = mode;
    if (_started) refreshSnapshot();
  }

  /// Стиль Aqsha — окошко рисуется в его цветах.
  void updateSkin(AppSkin skin) {
    if (skin == _skin) return;
    _skin = skin;
    if (_started) refreshSnapshot();
  }

  /// Забрать «входящие» и обновить снимок.
  Future<void> syncNow() => _enqueue(() async {
    await _inbox.drain((CapturedPayment payment) async {
      await _save(payment);
    });
    await _writeSnapshot();
  });

  /// Перезаписать снимок (повторные запросы в очереди схлопываются).
  Future<void> refreshSnapshot() {
    if (_refreshQueued) return _queue;
    _refreshQueued = true;
    return _enqueue(() {
      _refreshQueued = false;
      return _writeSnapshot();
    });
  }

  Future<void> dispose() async {
    for (final StreamSubscription<Object?> s in _subscriptions) {
      await s.cancel();
    }
    _subscriptions.clear();
    _lifecycle?.dispose();
    _lifecycle = null;
    _started = false;
    await _queue;
  }

  /// Пока язык неизвестен (дерево виджетов ещё не построено) — не пишем.
  Future<void> _writeSnapshot() async {
    final String? lang = _lang;
    if (lang == null) return;
    await _writer.write(
      await _buildSnapshot(lang: lang, theme: _theme, skin: _skin),
    );
  }

  Future<void> _enqueue(Future<void> Function() job) =>
      _queue = _queue.then((_) => _guarded(job));

  /// Сбой одной задачи не должен останавливать очередь.
  Future<void> _guarded(Future<void> Function() job) async {
    try {
      await job();
    } on Exception catch (error) {
      debugPrint('IosCaptureSync: $error');
    }
  }
}
