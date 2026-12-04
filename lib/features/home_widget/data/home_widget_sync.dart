import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

import '../../../core/theme/app_skin.dart';
import '../../budgets/domain/budget_progress.dart';
import '../../budgets/domain/budgets_repository.dart';
import '../../dashboard/domain/analytics_repository.dart';
import '../../dashboard/domain/period_summary.dart';
import '../domain/home_widget_figures.dart';
import '../domain/home_widget_gateway.dart';
import 'home_widget_snapshot.dart';

/// Держит виджеты на рабочем столе в актуальном виде: при запуске и
/// возврате в приложение, при изменении операций и бюджетов месяца и при
/// смене стиля, темы и языка. Частые изменения схлопываются паузой
/// [debounce]. Наступил новый месяц — подписка переезжает на него.
@lazySingleton
class HomeWidgetSync {
  HomeWidgetSync(
    this._analytics,
    this._budgets,
    this._gateway, {
    @ignoreParam DateTime Function()? clock,
    @ignoreParam Duration? debounce,
  }) : _clock = clock ?? DateTime.now,
       _debounce = debounce ?? const Duration(milliseconds: 800);

  final AnalyticsRepository _analytics;
  final BudgetsRepository _budgets;
  final HomeWidgetGateway _gateway;
  final DateTime Function() _clock;
  final Duration _debounce;

  final List<StreamSubscription<Object?>> _subs =
      <StreamSubscription<Object?>>[];
  AppLifecycleListener? _lifecycle;
  Timer? _timer;
  DateTime? _watchedMonth;
  PeriodSummary? _month;
  List<BudgetProgress>? _budgetList;
  String? _language;
  String _theme = 'system';
  AppSkin _skin = AppSkin.fallback;

  /// Начать следить (повторный вызов — мимо).
  void start() {
    if (_lifecycle != null) return;
    _lifecycle = AppLifecycleListener(onResume: _schedule);
    _watch();
  }

  /// Язык интерфейса (`kk` / `ru`) — строки виджетов.
  void updateLanguage(String code) {
    if (code == _language) return;
    _language = code;
    _schedule();
  }

  /// Тема Aqsha (`ThemeMode.name`).
  void updateTheme(String mode) {
    if (mode == _theme) return;
    _theme = mode;
    _schedule();
  }

  void updateSkin(AppSkin skin) {
    if (skin == _skin) return;
    _skin = skin;
    _schedule();
  }

  Future<void> stop() async {
    _timer?.cancel();
    _lifecycle?.dispose();
    _lifecycle = null;
    await _cancelWatch();
  }

  void _watch() {
    final DateTime now = _clock();
    final DateTime start = DateTime(now.year, now.month);
    _watchedMonth = start;
    _subs
      ..add(
        _analytics.watchPeriod(start, DateTime(now.year, now.month + 1)).listen(
          (PeriodSummary s) {
            _month = s;
            _schedule();
          },
        ),
      )
      ..add(
        _budgets.watchBudgets().listen((List<BudgetProgress> b) {
          _budgetList = b;
          _schedule();
        }),
      );
  }

  Future<void> _cancelWatch() async {
    await Future.wait(_subs.map((StreamSubscription<Object?> s) => s.cancel()));
    _subs.clear();
    _month = null;
    _budgetList = null;
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(_debounce, _publish);
  }

  Future<void> _publish() async {
    final DateTime now = _clock();
    if (_lifecycle != null && _watchedMonth != DateTime(now.year, now.month)) {
      await _cancelWatch();
      _watch();
      return;
    }
    final String? language = _language;
    final PeriodSummary? month = _month;
    final List<BudgetProgress>? budgets = _budgetList;
    // Язык приходит из дерева виджетов — к этому времени названия месяцев
    // уже загружены `flutter_localizations`.
    if (language == null || month == null || budgets == null) return;
    final Map<String, Object?> snapshot = homeWidgetSnapshot(
      figures: HomeWidgetFigures.of(today: now, month: month, budgets: budgets),
      languageCode: language,
      skin: _skin,
      theme: _theme,
    );
    await _gateway.publish(jsonEncode(snapshot));
  }
}
