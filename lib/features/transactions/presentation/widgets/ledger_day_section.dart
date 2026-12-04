import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/ledger_day.dart';
import '../../domain/transaction_list_item.dart';
import 'transaction_tile.dart';

/// День ленты в новых стилях: заголовок шрифтом стиля с итогом дня и
/// операции дня в одной карточке с радиусом стиля.
class LedgerDaySection extends StatelessWidget {
  const LedgerDaySection({super.key, required this.day, required this.lang});

  final LedgerDay day;
  final String lang;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _DayHeading(day: day, lang: lang),
          Card(
            child: Column(
              children: <Widget>[
                for (final (int i, TransactionListItem item)
                    in day.items.indexed) ...<Widget>[
                  if (i > 0) const Divider(indent: 12, endIndent: 12),
                  TransactionTile(item: item, lang: lang, inCard: true),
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
  const _DayHeading({required this.day, required this.lang});

  final LedgerDay day;
  final String lang;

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
    final int net = day.netMinor;
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 14, 2, 2),
      child: Row(
        children: <Widget>[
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
          Text(
            '${net < 0 ? '− ' : '+ '}${Money(net.abs()).format()}',
            style: skin.amount(style),
          ),
        ],
      ),
    );
  }
}
