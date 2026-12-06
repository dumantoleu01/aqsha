import 'package:flutter/material.dart';

import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/staggered_entrance.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/ledger_day.dart';
import '../cubit/transactions_state.dart';
import 'classic_ledger.dart';
import 'ledger_day_section.dart';
import 'month_totals_card.dart';

/// Страница месяца в «Операциях»: итоги месяца и записи по дням; пустой
/// месяц — подсказка.
class MonthLedgerPage extends StatelessWidget {
  const MonthLedgerPage({super.key, required this.state, required this.today});

  final TransactionsLoaded state;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final String lang = Localizations.localeOf(context).languageCode;
    final bool classic = context.skin.skin == AppSkin.classic;
    final List<LedgerDay> days = groupLedgerByDay(state.items);
    return ListView(
      key: PageStorageKey<String>('month-${state.month}'),
      // «+» нижней панели заходит на край списка.
      padding: const EdgeInsets.only(top: 4, bottom: 40),
      children: <Widget>[
        MonthTotalsCard(totals: state.totals),
        if (days.isEmpty) const _EmptyMonth(),
        for (final (int i, LedgerDay day) in days.indexed)
          StaggeredEntrance(
            key: ValueKey<DateTime>(day.date),
            index: i,
            child: classic
                ? ClassicLedgerDay(
                    day: day,
                    lang: lang,
                    today: today,
                    selected: state.selected,
                  )
                : LedgerDaySection(
                    day: day,
                    lang: lang,
                    today: today,
                    selected: state.selected,
                  ),
          ),
      ],
    );
  }
}

class _EmptyMonth extends StatelessWidget {
  const _EmptyMonth();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final Color muted = context.skin.muted;
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 72, 32, 0),
      child: Column(
        children: <Widget>[
          Icon(Icons.event_note_outlined, size: 44, color: muted),
          const SizedBox(height: 12),
          Text(
            l.txMonthEmpty,
            textAlign: TextAlign.center,
            style: context.skin.heading(text.titleMedium!),
          ),
          const SizedBox(height: 6),
          Text(
            l.txMonthEmptyHint,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: muted),
          ),
        ],
      ),
    );
  }
}
