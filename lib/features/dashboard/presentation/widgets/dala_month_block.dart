import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../transactions/presentation/widgets/day_entries_sheet.dart';
import '../../domain/month_overview.dart';
import '../day_part.dart';
import 'spend_calendar.dart';

/// Фирменный блок «Дала»: приветствие и дата, траты месяца антиквой,
/// «Свободно до зарплаты · ≈ N ₸ в день» ([freeCard]) и календарь трат по
/// дням.
class DalaMonthBlock extends StatelessWidget {
  const DalaMonthBlock({
    super.key,
    required this.overview,
    required this.freeCard,
  });

  final MonthOverview overview;

  /// «Свободно до зарплаты» — на месте прежнего «Осталось в месяце».
  final Widget freeCard;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TextStyle? muted = text.labelLarge?.copyWith(
      color: skin.muted,
      fontWeight: FontWeight.w600,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(_greeting(l, DayPart.of(overview.today)), style: muted),
        Text(
          weekdayDate(overview.today, lang),
          style: text.titleSmall?.copyWith(
            color: skin.ink,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          Money(overview.spentMinor).format(),
          style: skin.display(
            text.displaySmall!.copyWith(
              fontSize: 42,
              fontWeight: FontWeight.w600,
              height: 1.1,
              color: skin.ink,
            ),
          ),
        ),
        Text(l.dashSpentThisMonth, style: muted),
        const SizedBox(height: 10),
        freeCard,
        _CalendarCard(overview: overview),
      ],
    );
  }

  static String _greeting(AppLocalizations l, DayPart part) => switch (part) {
    DayPart.morning => l.dashGreetingMorning,
    DayPart.day => l.dashGreetingDay,
    DayPart.evening => l.dashGreetingEvening,
    DayPart.night => l.dashGreetingNight,
  };
}

/// Карточка «Декабрь · траты по дням» с календарём; тап по дню — шторка
/// с записями дня.
class _CalendarCard extends StatelessWidget {
  const _CalendarCard({required this.overview});

  final MonthOverview overview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    monthTitle(overview.today, lang),
                    style: skin.heading(
                      text.titleSmall!.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                Text(
                  l.dashSpendByDay,
                  style: text.labelLarge?.copyWith(
                    color: skin.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SpendCalendar(
              daily: overview.daily,
              month: overview.today,
              onDay: (DateTime day) => showDayEntriesSheet(context, day),
            ),
          ],
        ),
      ),
    );
  }
}
