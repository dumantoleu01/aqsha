import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/table_export_period.dart';
import '../table_labels.dart';
import '../cubit/table_export_cubit.dart';

/// Период выгрузки: этот год, прошлый, всё время или свой (календарь).
Future<void> showTablePeriodSheet(
  BuildContext context,
  TableExportCubit cubit,
) async {
  final AppLocalizations l = AppLocalizations.of(context);
  final TableExportPeriod? picked =
      await showModalBottomSheet<TableExportPeriod>(
        context: context,
        showDragHandle: true,
        builder: (BuildContext ctx) => SafeArea(
          child: RadioGroup<TableExportPeriod>(
            groupValue: cubit.state.period,
            onChanged: (TableExportPeriod? p) => Navigator.of(ctx).pop(p),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                  child: Text(
                    l.dataPeriodTitle,
                    style: Theme.of(ctx).textTheme.titleMedium,
                  ),
                ),
                for (final TableExportPeriod p in TableExportPeriod.values)
                  RadioListTile<TableExportPeriod>(
                    value: p,
                    title: Text(tablePeriodOption(l, p)),
                  ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      );
  if (picked == null || !context.mounted) return;
  if (picked != TableExportPeriod.custom) {
    cubit.setPeriod(picked);
    return;
  }
  final DateTime today = DateUtils.dateOnly(cubit.today);
  final DateTimeRange? range = await showDateRangePicker(
    context: context,
    firstDate: DateTime(2000),
    lastDate: today,
    initialDateRange: DateTimeRange(
      start: cubit.state.customStart ?? DateTime(today.year, today.month),
      end: cubit.state.customEnd ?? today,
    ),
  );
  if (range != null) cubit.setCustomRange(range.start, range.end);
}
