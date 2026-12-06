import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/money/money.dart';
import '../../../core/scene/scene_kind.dart';
import '../../../core/scene/scene_layer.dart';
import '../../../core/theme/app_skin.dart';
import '../../../core/theme/skin_context.dart';
import '../../../l10n/app_localizations.dart';
import '../../festive/presentation/widgets/festive_banner.dart';
import '../../payments/presentation/cubit/free_money_cubit.dart';
import '../../payments/presentation/widgets/free_until_payday_card.dart';
import '../../payments/presentation/widgets/upcoming_payments_card.dart';
import '../domain/period_summary.dart';
import 'cubit/dashboard_cubit.dart';
import 'cubit/dashboard_state.dart';
import 'cubit/month_overview_cubit.dart';
import 'dashboard_period.dart';
import 'widgets/dashboard_signature.dart';
import 'widgets/expense_pie.dart';
import 'widgets/summary_cards.dart';

String _periodLabel(AppLocalizations l, DashboardPeriod p) => switch (p) {
  DashboardPeriod.day => l.periodDay,
  DashboardPeriod.week => l.periodWeek,
  DashboardPeriod.month => l.periodMonth,
};

/// Дашборд: в дни праздника — баннер праздничного стиля; сверху —
/// фирменный блок стиля (у «Классики» — карточка баланса), «Свободно до
/// зарплаты» (у «Дала» — внутри её блока) и ближайшие платежи, ниже — общий
/// дашборд периода в токенах стиля. Поверх — сцена стиля (снег, искры).
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppSkin skin = context.skin.skin;
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<DashboardCubit>(create: (_) => getIt<DashboardCubit>()),
        // Ленивый: «Классике» сводка месяца не нужна.
        BlocProvider<MonthOverviewCubit>(
          create: (_) => getIt<MonthOverviewCubit>(),
        ),
        // «Свободно до зарплаты» и ближайшие платежи (фаза D).
        BlocProvider<FreeMoneyCubit>(create: (_) => getIt<FreeMoneyCubit>()),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Aqsha')),
        body: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (BuildContext context, DashboardState state) =>
              switch (state) {
                DashboardLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                DashboardLoaded() => _DashboardBody(state: state, skin: skin),
              },
        ),
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({required this.state, required this.skin});

  final DashboardLoaded state;
  final AppSkin skin;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final PeriodSummary s = state.summary;
    final Money balance = Money(state.totalBalanceMinor);
    return SceneLayer(
      kind: SceneKind.of(skin),
      child: ListView(
        // Снизу — место под «+» нижней панели.
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
        children: <Widget>[
          const FestiveBanner(),
          if (skin == AppSkin.classic) ...<Widget>[
            BalanceCard(label: l.dashTotalBalance, balance: balance),
            const FreeUntilPaydayCard(),
            const UpcomingPaymentsCard(),
          ] else ...<Widget>[
            DashboardSignature(skin: skin),
            if (skin != AppSkin.dala) ...<Widget>[
              const SizedBox(height: 12),
              const FreeUntilPaydayCard(),
            ],
            const UpcomingPaymentsCard(),
            const SizedBox(height: 16),
            BalanceRow(label: l.dashTotalBalance, balance: balance),
          ],
          const SizedBox(height: 16),
          SegmentedButton<DashboardPeriod>(
            segments: <ButtonSegment<DashboardPeriod>>[
              for (final DashboardPeriod p in DashboardPeriod.values)
                ButtonSegment<DashboardPeriod>(
                  value: p,
                  label: Text(_periodLabel(l, p)),
                ),
            ],
            selected: <DashboardPeriod>{state.period},
            onSelectionChanged: (Set<DashboardPeriod> sel) =>
                context.read<DashboardCubit>().setPeriod(sel.first),
          ),
          const SizedBox(height: 16),
          PeriodTotals(summary: s),
          const SizedBox(height: 24),
          Text(
            l.dashExpenseByCategory,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          if (s.expenseByCategory.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(child: Text(l.dashNoExpenses)),
            )
          else
            ExpensePie(summary: s, lang: lang),
        ],
      ),
    );
  }
}
