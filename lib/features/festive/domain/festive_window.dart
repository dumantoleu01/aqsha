import 'package:equatable/equatable.dart';

import '../../../core/theme/app_skin.dart';

/// Праздничный сезон: стиль и год, когда началось его окно. По [key]
/// помним «Не сейчас» и «включён баннером».
class FestiveSeason extends Equatable {
  const FestiveSeason(this.skin, this.year);

  final AppSkin skin;
  final int year;

  /// «janaJyl-2026» — новогодний сезон, начавшийся в декабре 2026.
  String get key => '${skin.name}-$year';

  @override
  List<Object?> get props => <Object?>[skin, year];
}

/// Дни (включительно), когда праздничный стиль предлагается баннером.
/// Окно может переходить через Новый год.
class FestiveWindow {
  const FestiveWindow(this.skin, {required this.from, required this.to});

  final AppSkin skin;
  final ({int month, int day}) from;
  final ({int month, int day}) to;

  /// Сезон окна, в который попадает [date]; `null` — не попадает.
  FestiveSeason? seasonOf(DateTime date) {
    final DateTime day = DateTime(date.year, date.month, date.day);
    final bool crossesYear = to.month < from.month;
    for (final int year in <int>[date.year, date.year - 1]) {
      final DateTime start = DateTime(year, from.month, from.day);
      final DateTime end = DateTime(
        crossesYear ? year + 1 : year,
        to.month,
        to.day,
      );
      if (!day.isBefore(start) && !day.isAfter(end)) {
        return FestiveSeason(skin, year);
      }
    }
    return null;
  }
}

/// День Независимости (16 декабря, 35 лет в 2026-м) и Новый год.
const List<FestiveWindow> festiveWindows = <FestiveWindow>[
  FestiveWindow(
    AppSkin.tauelsizdik,
    from: (month: 12, day: 14),
    to: (month: 12, day: 17),
  ),
  FestiveWindow(
    AppSkin.janaJyl,
    from: (month: 12, day: 20),
    to: (month: 1, day: 10),
  ),
];

/// Праздничный сезон на дату [date]; `null` — праздника нет.
FestiveSeason? festiveSeasonOn(DateTime date) {
  for (final FestiveWindow window in festiveWindows) {
    final FestiveSeason? season = window.seasonOf(date);
    if (season != null) return season;
  }
  return null;
}
