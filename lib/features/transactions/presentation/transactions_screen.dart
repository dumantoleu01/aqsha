import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_skin.dart';
import '../../../core/theme/skin_context.dart';
import '../../../core/ui/date_labels.dart';
import '../../../core/ui/ornament_divider.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/ledger_day.dart';
import '../domain/transaction_list_item.dart';
import 'cubit/transactions_cubit.dart';
import 'cubit/transactions_state.dart';
import 'widgets/ledger_day_section.dart';
import 'widgets/transaction_tile.dart';

/// Лента операций по дням. В новых стилях день — карточка с итогом дня в
/// заголовке, у «Дала» под заголовком экрана — орнамент; «Классика» — как
/// до стилей.
class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final AppSkin skin = context.skin.skin;
    return BlocProvider<TransactionsCubit>(
      create: (_) => getIt<TransactionsCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(l.txTitle),
          bottom: skin == AppSkin.dala ? const OrnamentDivider() : null,
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => context.go('/transactions/new'),
          icon: const Icon(Icons.add),
          label: Text(l.txAdd),
        ),
        body: BlocBuilder<TransactionsCubit, TransactionsState>(
          builder: (BuildContext context, TransactionsState state) =>
              switch (state) {
                TransactionsLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                TransactionsLoaded(:final List<TransactionListItem> items) =>
                  items.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(l.txEmpty, textAlign: TextAlign.center),
                          ),
                        )
                      : _Ledger(
                          days: groupLedgerByDay(items),
                          classic: skin == AppSkin.classic,
                        ),
              },
        ),
      ),
    );
  }
}

class _Ledger extends StatelessWidget {
  const _Ledger({required this.days, required this.classic});

  final List<LedgerDay> days;

  /// «Классика»: заголовок дня и строки без карточек.
  final bool classic;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: <Widget>[
        for (final LedgerDay day in days)
          if (classic) ...<Widget>[
            _DayHeader(
              label: formatDayHeader(
                day.date,
                today: l.dayToday,
                yesterday: l.dayYesterday,
                locale: lang,
              ),
            ),
            for (final TransactionListItem item in day.items)
              TransactionTile(item: item, lang: lang),
          ] else
            LedgerDaySection(day: day, lang: lang),
      ],
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
