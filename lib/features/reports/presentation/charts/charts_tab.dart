import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/charts_cubit.dart';
import '../cubit/charts_state.dart';
import 'charts_controls.dart';
import 'dynamics_page.dart';
import 'page_dots.dart';
import 'period_strip.dart';
import 'structure_page.dart';

/// «Отчёты → Графики»: расходы или доходы, тип периода, вкладки периодов и
/// две страницы, листаются свайпом: структура (пончик и рейтинг) и
/// «Динамика» (столбики, сравнение, что изменилось).
class ChartsTab extends StatefulWidget {
  const ChartsTab({super.key});

  @override
  State<ChartsTab> createState() => _ChartsTabState();
}

class _ChartsTabState extends State<ChartsTab> {
  final PageController _pages = PageController();

  /// Чисто вид: какая страница видна — для точек.
  int _page = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _showPage(int page) => _pages.animateToPage(
    page,
    duration: AppMotion.of(context, AppMotion.medium),
    curve: AppMotion.standard,
  );

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocBuilder<ChartsCubit, ChartsState>(
      builder: (BuildContext context, ChartsState state) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ChartsControls(state: state),
          PeriodStrip(state: state),
          PageDots(
            labels: <String>[l.chartsStructure, l.chartsDynamics],
            index: _page,
            onTap: _showPage,
          ),
          Expanded(
            child: PageView(
              controller: _pages,
              onPageChanged: (int page) => setState(() => _page = page),
              children: <Widget>[
                StructurePage(state: state),
                DynamicsPage(state: state),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
