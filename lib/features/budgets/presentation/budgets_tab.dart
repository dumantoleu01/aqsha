import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/ui/empty_hint.dart';
import '../../../core/ui/form_rows.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/budget_progress.dart';
import 'cubit/budgets_cubit.dart';
import 'cubit/budgets_state.dart';
import 'widgets/category_budget_row.dart';
import 'widgets/overall_budget_card.dart';

/// «Отчёты → Бюджеты»: сверху общий бюджет месяца (кольцо, «осталось»,
/// «≈ в день», темп), ниже — бюджеты категорий. Тап по общему — его
/// форма; свайп влево по бюджету категории — удалить.
class BudgetsTab extends StatelessWidget {
  const BudgetsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocBuilder<BudgetsCubit, BudgetsState>(
      builder: (BuildContext context, BudgetsState state) => switch (state) {
        BudgetsLoading() => const Center(child: CircularProgressIndicator()),
        final BudgetsLoaded s => ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: <Widget>[
            FormSectionLabel(l.budOverallTitle),
            OverallBudgetCard(
              status: s.overallStatus,
              onTap: () => context.push(AppRoutes.overallBudget),
            ),
            _CategoriesHeader(onAdd: () => context.push(AppRoutes.newBudget)),
            if (s.categoryBudgets.isEmpty)
              EmptyHint(
                icon: Icons.savings_outlined,
                text: l.budCategoryEmpty,
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              )
            else
              _CategoryBudgets(budgets: s.categoryBudgets, today: s.today),
          ],
        ),
      },
    );
  }
}

/// «ПО КАТЕГОРИЯМ                + Бюджет».
class _CategoriesHeader extends StatelessWidget {
  const _CategoriesHeader({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Row(
      children: <Widget>[
        Expanded(child: FormSectionLabel(l.budByCategory)),
        TextButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add_rounded, size: 18),
          label: Text(l.budAdd),
        ),
      ],
    );
  }
}

class _CategoryBudgets extends StatelessWidget {
  const _CategoryBudgets({required this.budgets, required this.today});

  final List<BudgetProgress> budgets;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final BudgetsCubit cubit = context.read<BudgetsCubit>();
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          for (final (int i, BudgetProgress b) in budgets.indexed) ...<Widget>[
            if (i > 0) const Divider(indent: 58, endIndent: 12),
            CategoryBudgetRow(
              budget: b,
              today: today,
              onDelete: () => cubit.delete(b.id),
            ),
          ],
        ],
      ),
    );
  }
}
