import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/router/reports_tab.dart';
import '../../../l10n/app_localizations.dart';
import '../../budgets/presentation/budgets_tab.dart';
import '../../budgets/presentation/cubit/budgets_cubit.dart';
import 'charts/charts_tab.dart';
import 'cubit/charts_cubit.dart';
import 'cubit/year_stats_cubit.dart';
import 'stats/stats_tab.dart';

/// Вкладка «Отчёты»: сегменты Графики · Статистика · Бюджеты. Выбранный
/// сегмент и состояние каждого живут, пока жива вкладка (вся сессия —
/// ветки нижней панели не пересоздаются). [tab] — сегмент из адреса
/// (`/reports?tab=budgets`).
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key, this.tab = ReportsTab.charts});

  final ReportsTab tab;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<Object?>>[
        BlocProvider<ChartsCubit>(create: (_) => getIt<ChartsCubit>()),
        BlocProvider<YearStatsCubit>(create: (_) => getIt<YearStatsCubit>()),
        BlocProvider<BudgetsCubit>(create: (_) => getIt<BudgetsCubit>()),
      ],
      child: DefaultTabController(
        length: ReportsTab.values.length,
        initialIndex: tab.index,
        child: _ReportsView(tab: tab),
      ),
    );
  }
}

class _ReportsView extends StatefulWidget {
  const _ReportsView({required this.tab});

  final ReportsTab tab;

  @override
  State<_ReportsView> createState() => _ReportsViewState();
}

class _ReportsViewState extends State<_ReportsView> {
  /// Перешли по адресу с другим сегментом — показать его.
  @override
  void didUpdateWidget(_ReportsView old) {
    super.didUpdateWidget(old);
    if (old.tab != widget.tab) {
      DefaultTabController.of(context).index = widget.tab.index;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TabController tabs = DefaultTabController.of(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        bottom: TabBar(
          tabs: <Widget>[
            Tab(text: l.reportsCharts),
            Tab(text: l.reportsStats),
            Tab(text: l.budTitle),
          ],
        ),
      ),
      body: ListenableBuilder(
        listenable: tabs,
        builder: (BuildContext context, Widget? _) => IndexedStack(
          index: tabs.index,
          children: const <Widget>[ChartsTab(), StatsTab(), BudgetsTab()],
        ),
      ),
    );
  }
}
