import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/money/money.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/ledger_month.dart';
import '../../domain/transaction_list_item.dart';
import '../cubit/transaction_search_state.dart';
import 'entry_tile.dart';

/// Найденное: «Найдено N · за все месяцы» с итогом и записи по месяцам с
/// подсветкой совпадений. Искать нечего — подсказка; пусто — «Ничего».
class SearchResults extends StatelessWidget {
  const SearchResults({super.key, required this.state});

  final TransactionSearchState state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final List<TransactionListItem>? results = state.results;
    if (results == null) {
      return _Hint(icon: Icons.manage_search_rounded, text: l.searchIdle);
    }
    if (results.isEmpty) {
      return _Hint(icon: Icons.search_off_rounded, text: l.searchNothing);
    }
    final String lang = Localizations.localeOf(context).languageCode;
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: <Widget>[
        _FoundLine(found: state.found, netMinor: state.netMinor),
        for (final LedgerMonthGroup g in state.groups) ...<Widget>[
          _MonthLabel(
            text: '${monthTitle(g.month.start, lang)} ${g.month.year}'
                .toUpperCase(),
          ),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: <Widget>[
                for (final (int i, TransactionListItem item)
                    in g.items.indexed) ...<Widget>[
                  if (i > 0) const Divider(indent: 12, endIndent: 12),
                  EntryTile(
                    item: item,
                    lang: lang,
                    inCard: true,
                    withDate: true,
                    highlight: state.filter.query,
                    onTap: () => context.push(AppRoutes.entry(item.id)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// «Найдено 9 · за все месяцы      − 17 640 ₸».
class _FoundLine extends StatelessWidget {
  const _FoundLine({required this.found, required this.netMinor});

  final int found;
  final int netMinor;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 6, 2, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: <Widget>[
          Expanded(
            child: Text(
              AppLocalizations.of(context).searchFound(found),
              style: text.labelLarge?.copyWith(color: skin.muted),
            ),
          ),
          Text(
            Money(netMinor).formatSigned(),
            style: skin.display(
              text.titleMedium!.copyWith(
                color: skin.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthLabel extends StatelessWidget {
  const _MonthLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(2, 14, 2, 6),
    child: Text(
      text,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        color: context.skin.muted,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.8,
      ),
    ),
  );
}

class _Hint extends StatelessWidget {
  const _Hint({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final Color muted = context.skin.muted;
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 64, 32, 0),
      child: Column(
        children: <Widget>[
          Icon(icon, size: 44, color: muted),
          const SizedBox(height: 12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: muted),
          ),
        ],
      ),
    );
  }
}
