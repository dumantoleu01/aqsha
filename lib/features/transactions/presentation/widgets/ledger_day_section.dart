import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/ledger_day.dart';
import '../../domain/transaction_list_item.dart';
import '../cubit/transactions_cubit.dart';
import 'select_circle.dart';
import 'transaction_tile.dart';

/// День ленты в новых стилях: заголовок шрифтом стиля с итогом дня и
/// операции дня в одной карточке с радиусом стиля. В режиме выбора тап по
/// заголовку выбирает (или снимает) весь день.
class LedgerDaySection extends StatelessWidget {
  const LedgerDaySection({
    super.key,
    required this.day,
    required this.lang,
    this.selected = const <int>{},
  });

  final LedgerDay day;
  final String lang;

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
          _DayHeading(day: day, lang: lang, selected: selected),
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

/// «Сегодня … − 6 640 ₸»: дата шрифтом заголовков стиля и итог дня.
class _DayHeading extends StatelessWidget {
  const _DayHeading({
    required this.day,
    required this.lang,
    required this.selected,
  });

  final LedgerDay day;
  final String lang;
  final Set<int> selected;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextStyle style = skin.heading(
      Theme.of(context).textTheme.labelLarge!.copyWith(
        color: skin.muted,
        fontWeight: FontWeight.w700,
      ),
    );
    final bool selecting = selected.isNotEmpty;
    return InkWell(
      onTap: selecting
          ? () => context.read<TransactionsCubit>().toggleDay(day.date)
          : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(2, 14, 2, 2),
        child: Row(
          children: <Widget>[
            if (selecting) ...<Widget>[
              SelectCircle(selected: day.isAllSelected(selected), size: 18),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Text(
                formatDayHeader(
                  day.date,
                  today: l.dayToday,
                  yesterday: l.dayYesterday,
                  locale: lang,
                ),
                style: style,
              ),
            ),
            Text(Money(day.netMinor).formatSigned(), style: skin.amount(style)),
          ],
        ),
      ),
    );
  }
}

extension LedgerDaySelection on LedgerDay {
  /// Все операции дня среди [selected].
  bool isAllSelected(Set<int> selected) =>
      items.every((TransactionListItem i) => selected.contains(i.id));
}
