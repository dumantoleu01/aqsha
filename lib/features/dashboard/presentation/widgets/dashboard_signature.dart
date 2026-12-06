import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_skin.dart';
import '../../../payments/presentation/widgets/free_until_payday_card.dart';
import '../../domain/month_overview.dart';
import '../cubit/month_overview_cubit.dart';
import '../cubit/month_overview_state.dart';
import 'dala_month_block.dart';
import 'jana_jyl_block.dart';
import 'pop_today_block.dart';
import 'tauelsizdik_block.dart';
import 'tun_pace_block.dart';

/// Верх дашборда — фирменный блок стиля [skin] на сводке месяца. У
/// «Классики» блока нет.
class DashboardSignature extends StatelessWidget {
  const DashboardSignature({super.key, required this.skin});

  final AppSkin skin;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MonthOverviewCubit, MonthOverviewState>(
      builder: (BuildContext context, MonthOverviewState state) =>
          switch (state) {
            MonthOverviewLoading() => const SizedBox.shrink(),
            MonthOverviewLoaded(:final MonthOverview overview) =>
              switch (skin) {
                AppSkin.tun => TunPaceBlock(overview: overview),
                AppSkin.tauelsizdik => TauelsizdikBlock(overview: overview),
                AppSkin.janaJyl => JanaJylBlock(overview: overview),
                // «Қара» получает свой блок в Т6.
                AppSkin.qara => TunPaceBlock(overview: overview, live: true),
                AppSkin.dala => DalaMonthBlock(
                  overview: overview,
                  freeCard: const FreeUntilPaydayCard(),
                ),
                AppSkin.pop => PopTodayBlock(overview: overview),
                AppSkin.classic => const SizedBox.shrink(),
              },
          },
    );
  }
}
