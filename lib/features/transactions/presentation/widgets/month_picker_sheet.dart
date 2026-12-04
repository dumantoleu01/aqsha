import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/ui/year_switcher.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/month_picker_cubit.dart';
import '../cubit/month_picker_state.dart';
import 'month_picker_cell.dart';

/// Шторка выбора месяца: год (◂ 2026 ▸), 12 месяцев сеткой с расходами,
/// «Этот месяц». Возвращает выбранный месяц; закрыли — `null`.
Future<CalendarMonth?> showMonthPicker(
  BuildContext context, {
  required CalendarMonth selected,
}) => showModalBottomSheet<CalendarMonth>(
  context: context,
  useRootNavigator: true,
  showDragHandle: true,
  isScrollControlled: true,
  builder: (_) => BlocProvider<MonthPickerCubit>(
    create: (_) => getIt<MonthPickerCubit>()..open(selected),
    child: const _MonthPicker(),
  ),
);

class _MonthPicker extends StatelessWidget {
  const _MonthPicker();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocBuilder<MonthPickerCubit, MonthPickerState>(
      builder: (BuildContext context, MonthPickerState state) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              YearSwitcher(
                year: state.year,
                onPrevious: context.read<MonthPickerCubit>().previousYear,
                onNext: state.canGoNextYear
                    ? context.read<MonthPickerCubit>().nextYear
                    : null,
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                childAspectRatio: 2.2,
                children: <Widget>[
                  for (int m = 1; m <= 12; m++)
                    MonthPickerCell(
                      month: CalendarMonth(state.year, m),
                      state: state,
                      onTap: () => Navigator.of(
                        context,
                      ).pop(CalendarMonth(state.year, m)),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(state.current),
                child: Text(l.monthThis),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
