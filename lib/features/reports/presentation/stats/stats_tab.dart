import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/ui/year_switcher.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../transactions/domain/ledger_month.dart';
import '../../../transactions/presentation/widgets/month_totals_card.dart';
import '../../domain/year_stats.dart';
import '../cubit/year_stats_cubit.dart';
import '../cubit/year_stats_state.dart';
import 'stats_month_row.dart';

/// «Отчёты → Статистика»: год (◂ 2026 ▸), итог года и месяцы с доходом,
/// расходом и балансом (переводы не входят). Тап по месяцу — «Операции»
/// на этом месяце.
class StatsTab extends StatelessWidget {
  const StatsTab({super.key});

  void _openMonth(BuildContext context, CalendarMonth month) => context.go(
    AppRoutes.ledgerMonth(month),
    extra: LedgerMonthRequest(month),
  );

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final YearStatsCubit cubit = context.read<YearStatsCubit>();
    return BlocBuilder<YearStatsCubit, YearStatsState>(
      builder: (BuildContext context, YearStatsState state) {
        final YearStats? stats = state.stats;
        final CalendarMonth current = CalendarMonth.of(state.today);
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
          children: <Widget>[
            YearSwitcher(
              year: state.year,
              onPrevious: cubit.previousYear,
              onNext: state.canGoNext ? cubit.nextYear : null,
            ),
            const SizedBox(height: 8),
            if (stats != null) ...<Widget>[
              MonthTotalsCard(
                margin: EdgeInsets.zero,
                totals: MonthTotals(
                  expenseMinor: stats.expenseMinor,
                  incomeMinor: stats.incomeMinor,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                margin: EdgeInsets.zero,
                child: Column(
                  children: <Widget>[
                    const StatsHeaderRow(),
                    for (final MonthStat m in stats.months)
                      StatsMonthRow(
                        key: StatsMonthRow.keyOf(m.month),
                        stat: m,
                        current: m.month == current,
                        onTap: () => _openMonth(context, m.month),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  l.statsHint,
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium?.copyWith(color: context.skin.muted),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
