import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/period_range.dart';
import '../cubit/charts_cubit.dart';
import '../cubit/charts_state.dart';
import 'custom_range_picker.dart';

/// Расходы / Доходы и Неделя / Месяц / Год / Свой. «Свой» — календарь
/// диапазона дат.
class ChartsControls extends StatelessWidget {
  const ChartsControls({super.key, required this.state});

  final ChartsState state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ChartsCubit cubit = context.read<ChartsCubit>();
    const ButtonStyle compact = ButtonStyle(
      visualDensity: VisualDensity(horizontal: -2, vertical: -2),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SegmentedButton<EntryType>(
            showSelectedIcon: false,
            style: compact,
            segments: <ButtonSegment<EntryType>>[
              ButtonSegment<EntryType>(
                value: EntryType.expense,
                label: Text(l.dashExpense),
              ),
              ButtonSegment<EntryType>(
                value: EntryType.income,
                label: Text(l.dashIncome),
              ),
            ],
            selected: <EntryType>{state.kind},
            onSelectionChanged: (Set<EntryType> s) => cubit.setKind(s.first),
          ),
          const SizedBox(height: 8),
          SegmentedButton<PeriodType>(
            showSelectedIcon: false,
            style: compact,
            segments: <ButtonSegment<PeriodType>>[
              for (final (PeriodType t, String label) in <(PeriodType, String)>[
                (PeriodType.week, l.periodWeek),
                (PeriodType.month, l.periodMonth),
                (PeriodType.year, l.periodYear),
                (PeriodType.custom, l.periodCustom),
              ])
                ButtonSegment<PeriodType>(
                  value: t,
                  label: Text(label, maxLines: 1),
                ),
            ],
            selected: <PeriodType>{state.periodType},
            onSelectionChanged: (Set<PeriodType> s) =>
                s.first == PeriodType.custom
                ? pickCustomRange(context, cubit, state)
                : cubit.setPeriodType(s.first),
          ),
        ],
      ),
    );
  }
}
