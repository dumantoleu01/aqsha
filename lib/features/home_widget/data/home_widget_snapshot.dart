import 'dart:ui';

import '../../../core/money/money.dart';
import '../../../core/theme/app_skin.dart';
import '../../../core/theme/skin_tokens.dart';
import '../../../core/ui/date_labels.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/home_widget_figures.dart';

/// Снимок для нативных виджетов (Kotlin, позже — Swift): готовые строки на
/// языке интерфейса, доли полос и цвета стиля для светлой и тёмной темы.
/// Тема `system` — виджет сам выбирает по ночному режиму телефона.
/// Контракт — `docs/home-widget.md`.
Map<String, Object?> homeWidgetSnapshot({
  required HomeWidgetFigures figures,
  required String languageCode,
  required AppSkin skin,
  required String theme,
}) {
  final AppLocalizations l = lookupAppLocalizations(Locale(languageCode));
  final DateTime d = figures.date;
  return <String, Object?>{
    'v': 1,
    'lang': languageCode,
    'date': '${d.year}-${_two(d.month)}-${_two(d.day)}',
    'monthKey': '${d.year}-${_two(d.month)}',
    'theme': theme,
    'colors': <String, Object?>{
      for (final Brightness b in Brightness.values)
        b.name: _colors(SkinTokens.of(skin, b)),
    },
    'today': _today(l, figures),
    'month': _month(l, figures, languageCode),
  };
}

Map<String, Object?> _today(AppLocalizations l, HomeWidgetFigures f) {
  final int? allowance = f.allowanceMinor;
  final int? tomorrow = f.tomorrowAllowanceMinor;
  return <String, Object?>{
    'label': l.widgetToday,
    'value': _money(f.spentTodayMinor),
    'zero': _money(0),
    'footer': allowance == null ? '' : l.widgetOfAllowance(_money(allowance)),
    'nextFooter': tomorrow == null ? '' : l.widgetOfAllowance(_money(tomorrow)),
    'progress': allowance == null ? -1.0 : _share(f.spentTodayMinor, allowance),
    'over': allowance != null && f.spentTodayMinor > allowance,
  };
}

Map<String, Object?> _month(
  AppLocalizations l,
  HomeWidgetFigures f,
  String languageCode,
) {
  final int? limit = f.budgetLimitMinor;
  final int remaining = f.remainingMinor ?? 0;
  final bool over = limit != null && remaining < 0;
  return <String, Object?>{
    'title': monthTitle(f.date, languageCode),
    'days': l.widgetDayOfMonth(f.day, f.daysInMonth),
    'spentLabel': l.widgetSpent,
    'spent': _money(f.monthSpentMinor),
    'leftLabel': limit == null ? '' : (over ? l.widgetOver : l.widgetLeft),
    'left': limit == null ? '' : _money(remaining.abs()),
    'over': over,
    'progress': limit == null ? f.paceShare : f.budgetShare,
    'pace': limit == null ? -1.0 : f.paceShare,
    'footerLeft': limit == null ? '' : l.widgetBudget(_money(limit)),
    'footerRight': limit == null
        ? l.widgetAvgPerDay(_money(f.averagePerDayMinor))
        : l.widgetPerDay(_money(f.perDayMinor ?? 0)),
  };
}

Map<String, Object?> _colors(SkinTokens t) => <String, Object?>{
  'surface': t.surface.toARGB32(),
  'ink': t.ink.toARGB32(),
  'muted': t.muted.toARGB32(),
  'accent': t.accent.toARGB32(),
  'accentInk': t.onAccentContainer.toARGB32(),
  'onAccent': t.onAccent.toARGB32(),
  'track': t.surface2.toARGB32(),
  'error': t.error.toARGB32(),
};

/// Доля [part] от [whole], 0…1; от нуля — полная полоса, если тратили.
double _share(int part, int whole) {
  if (whole <= 0) return part > 0 ? 1.0 : 0.0;
  return (part / whole).clamp(0.0, 1.0);
}

/// В виджете тиыны — шум: целые тенге.
String _money(int minor) => Money(minor).roundedToMajor().format();

String _two(int n) => n.toString().padLeft(2, '0');
