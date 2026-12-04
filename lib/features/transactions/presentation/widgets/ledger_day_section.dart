import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/ledger_day.dart';
import '../../domain/transaction_list_item.dart';
import '../cubit/transactions_cubit.dart';
import 'day_totals.dart';
import 'select_circle.dart';
import 'transaction_tile.dart';

/// День ленты в новых стилях: «17 декабря · чт · сегодня» шрифтом стиля,
/// справа крупно расходы дня (доход — отдельно зелёным), ниже — записи
/// дня в одной карточке. В режиме выбора тап по заголовку выбирает (или
/// снимает) весь день.
class LedgerDaySection extends StatelessWidget {
  const LedgerDaySection({
    super.key,
    required this.day,
    required this.lang,
    required this.today,
    this.selected = const <int>{},
  });

  final LedgerDay day;
  final String lang;

  /// Сейчас — для «сегодня» и «вчера».
  final DateTime today;

  /// Выбранные операции; не пусто — режим выбора.
  final Set<int> selected;

  @override
  Widget build(BuildContext context) {
    final bool selecting = selected.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _DayHeading(day: day, lang: lang, today: today, selected: selected),
          Card(
            child: Column(
              children: <Widget>[
                for (final (int i, TransactionListItem item)
                    in day.items.indexed) ...<Widget>[
                  if (i > 0) const Divider(indent: 12, endIndent: 12),
                  TransactionTile(
                    item: item,
                    lang: lang,
                    inCard: true,
                    selecting: selecting,
                    selected: selected.contains(item.id),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DayHeading extends StatelessWidget {
  const _DayHeading({
    required this.day,
    required this.lang,
    required this.today,
    required this.selected,
  });

  final LedgerDay day;
  final String lang;
  final DateTime today;
  final Set<int> selected;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final bool selecting = selected.isNotEmpty;
    return InkWell(
      onTap: selecting
          ? () => context.read<TransactionsCubit>().toggleDay(day.date)
          : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(2, 16, 2, 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            if (selecting) ...<Widget>[
              SelectCircle(selected: day.isAllSelected(selected), size: 18),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    dayAndMonth(day.date, lang),
                    style: skin.heading(
                      text.titleSmall!.copyWith(
                        color: skin.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    _weekdayLine(AppLocalizations.of(context)),
                    style: text.labelSmall?.copyWith(color: skin.muted),
                  ),
                ],
              ),
            ),
            DayTotals(
              expenseMinor: day.expenseMinor,
              incomeMinor: day.incomeMinor,
            ),
          ],
        ),
      ),
    );
  }

  /// «чт · сегодня», «ср · вчера», «вт».
  String _weekdayLine(AppLocalizations l) {
    final String weekday = weekdayShort(day.date, lang);
    final String relative = formatDayHeader(
      day.date,
      today: l.dayToday,
      yesterday: l.dayYesterday,
      locale: lang,
      now: today,
    );
    final bool near = relative == l.dayToday || relative == l.dayYesterday;
    return near ? '$weekday · ${relative.toLowerCase()}' : weekday;
  }
}

extension LedgerDaySelection on LedgerDay {
  /// Все операции дня среди [selected].
  bool isAllSelected(Set<int> selected) =>
      items.every((TransactionListItem i) => selected.contains(i.id));
}
