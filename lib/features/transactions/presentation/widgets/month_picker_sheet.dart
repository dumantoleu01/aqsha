import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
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
              _YearRow(state: state),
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

/// «◂ 2026 ▸»: вперёд дальше текущего года — нельзя.
class _YearRow extends StatelessWidget {
  const _YearRow({required this.state});

  final MonthPickerState state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final MonthPickerCubit cubit = context.read<MonthPickerCubit>();
    return Row(
      children: <Widget>[
        IconButton.filledTonal(
          tooltip: l.monthPrevYear,
          onPressed: cubit.previousYear,
          icon: const Icon(Icons.chevron_left_rounded),
        ),
        Expanded(
          child: Text(
            '${state.year}',
            textAlign: TextAlign.center,
            style: skin.display(
              Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w700,
                color: skin.ink,
              ),
            ),
          ),
        ),
        IconButton.filledTonal(
          tooltip: l.monthNextYear,
          onPressed: state.canGoNextYear ? cubit.nextYear : null,
          icon: const Icon(Icons.chevron_right_rounded),
        ),
      ],
    );
  }
}
