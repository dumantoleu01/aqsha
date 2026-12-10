import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../payments/presentation/cubit/day_payments_cubit.dart';
import '../../../payments/presentation/widgets/day_payments_section.dart';
import '../../domain/ledger_day.dart';
import '../../domain/transaction_list_item.dart';
import '../cubit/day_entries_cubit.dart';
import '../cubit/day_entries_state.dart';
import 'day_totals.dart';
import 'entry_tile.dart';

/// Шторка «Записи за 17 дек.»: итог дня, платежи по графику этого дня с
/// «Оплатить» и записи; тап по записи — правка (шторка остаётся под ней и
/// обновляется). Открывается из календаря месяца и из календаря «Дала» на
/// главной.
Future<void> showDayEntriesSheet(
  BuildContext context,
  DateTime day, {
  Set<int> accountIds = const <int>{},
}) => showModalBottomSheet<void>(
  context: context,
  useRootNavigator: true,
  showDragHandle: true,
  isScrollControlled: true,
  builder: (_) => MultiBlocProvider(
    providers: <BlocProvider<dynamic>>[
      BlocProvider<DayEntriesCubit>(
        create: (_) =>
            getIt<DayEntriesCubit>()..open(day, accountIds: accountIds),
      ),
      BlocProvider<DayPaymentsCubit>(
        create: (_) => getIt<DayPaymentsCubit>()..open(day),
      ),
    ],
    child: const _DayEntries(),
  ),
);

class _DayEntries extends StatelessWidget {
  const _DayEntries();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.7,
      ),
      child: SafeArea(
        child: BlocBuilder<DayEntriesCubit, DayEntriesState>(
          builder: (BuildContext context, DayEntriesState state) =>
              switch (state) {
                DayEntriesLoading() => const SizedBox(height: 160),
                DayEntriesLoaded(:final LedgerDay day) => _Loaded(day: day),
              },
        ),
      ),
    );
  }
}

class _Loaded extends StatelessWidget {
  const _Loaded({required this.day});

  final LedgerDay day;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final TextTheme text = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 6),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  l.dayEntriesTitle(shortDayMonth(day.date, lang)),
                  style: context.skin.heading(
                    text.titleMedium!.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              DayTotals(
                expenseMinor: day.expenseMinor,
                incomeMinor: day.incomeMinor,
              ),
            ],
          ),
        ),
        const DayPaymentsSection(),
        if (day.items.isEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Text(
              l.dayNoEntries,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: context.skin.muted),
            ),
          )
        else
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.only(bottom: 12),
              children: <Widget>[
                for (final TransactionListItem item in day.items)
                  EntryTile(
                    item: item,
                    lang: lang,
                    onTap: () => context.push(AppRoutes.entry(item.id)),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
