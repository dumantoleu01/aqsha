import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/ui/empty_hint.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dashboard/domain/category_spending.dart';
import '../../../transactions/domain/transaction_filter.dart';
import '../../domain/category_breakdown.dart';
import '../cubit/charts_state.dart';
import 'breakdown_donut.dart';
import 'category_rank_row.dart';

/// Страница «Структура»: пончик с суммой и долями, ниже — рейтинг всех
/// категорий. Тап по категории — её записи за этот период (поиск).
class StructurePage extends StatelessWidget {
  const StructurePage({super.key, required this.state});

  final ChartsState state;

  void _openCategory(BuildContext context, int categoryId) => context.push(
    AppRoutes.search,
    extra: TransactionFilter(
      categoryIds: <int>{categoryId},
      types: <EntryType>{state.kind},
      from: state.selected.start,
      to: state.selected.end,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final CategoryBreakdown? breakdown = state.report?.breakdown;
    if (breakdown == null) return const SizedBox.shrink();
    if (breakdown.categories.isEmpty) {
      return EmptyHint(
        icon: Icons.donut_large_rounded,
        text: state.kind == EntryType.income
            ? l.chartsEmptyIncome
            : l.chartsEmptyExpense,
        padding: const EdgeInsets.fromLTRB(32, 40, 32, 0),
      );
    }
    final int max = breakdown.categories.first.totalMinor;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: <Widget>[
        BreakdownDonut(breakdown: breakdown, kind: state.kind),
        FormSectionLabel(l.chartsRanking),
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              for (final (int i, CategorySpending c)
                  in breakdown.categories.indexed) ...<Widget>[
                if (i > 0) const Divider(indent: 58, endIndent: 12),
                CategoryRankRow(
                  category: c,
                  share: max == 0 ? 0 : c.totalMinor / max,
                  percent: breakdown.percentOf(c.totalMinor),
                  onTap: switch (c.categoryId) {
                    final int id => () => _openCategory(context, id),
                    null => null,
                  },
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
