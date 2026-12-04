import 'package:intl/intl.dart';

import '../../../core/ui/date_labels.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/period_range.dart';

/// Вкладка периода над пончиком: «Этот месяц», «Нояб», «Дек 2025»,
/// «23–29 нояб.», «2025».
String periodChipLabel(
  AppLocalizations l,
  PeriodRange r, {
  required DateTime today,
  required String lang,
}) {
  final bool current = r.isCurrent(today);
  return switch (r.type) {
    PeriodType.month when current => l.monthThis,
    PeriodType.week when current => l.chartsThisWeek,
    PeriodType.year when current => l.chartsThisYear,
    PeriodType.month =>
      r.start.year == today.year
          ? shortMonthName(r.start, lang)
          : '${shortMonthName(r.start, lang)} ${r.start.year}',
    PeriodType.week => shortDayRange(r.start, r.last, lang),
    PeriodType.year => '${r.start.year}',
    PeriodType.custom => dayRangeLabel(r, lang, today: today),
  };
}

/// Дни периода: «3 декабря», «1–17 декабря», «28 нояб. – 4 дек.»; не в
/// этом году — с годом.
String dayRangeLabel(PeriodRange r, String lang, {required DateTime today}) =>
    dayRangeText(r.start, r.last, lang, today: today);

/// Подпись столбика «Динамики»: «Июль», «23 нояб.», «2025».
String barLabel(PeriodRange r, String lang) => switch (r.type) {
  PeriodType.month => shortMonthName(r.start, lang),
  PeriodType.year => '${r.start.year}',
  PeriodType.week || PeriodType.custom => DateFormat.MMMd(lang).format(r.start),
};

/// С чем сравниваем: «в предыдущем месяце», «алдыңғы аптамен».
String previousPeriodLabel(AppLocalizations l, PeriodType type) =>
    switch (type) {
      PeriodType.week => l.chartsPrevWeek,
      PeriodType.month => l.chartsPrevMonth,
      PeriodType.year => l.chartsPrevYear,
      PeriodType.custom => l.chartsPrevPeriod,
    };
