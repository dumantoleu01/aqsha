import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/csv_export_period.dart';
import '../csv_labels.dart';
import '../cubit/csv_export_cubit.dart';

/// Период выгрузки: этот год, прошлый, всё время или свой (календарь).
Future<void> showCsvPeriodSheet(
  BuildContext context,
  CsvExportCubit cubit,
) async {
  final AppLocalizations l = AppLocalizations.of(context);
  final CsvExportPeriod? picked = await showModalBottomSheet<CsvExportPeriod>(
    context: context,
    showDragHandle: true,
    builder: (BuildContext ctx) => SafeArea(
      child: RadioGroup<CsvExportPeriod>(
        groupValue: cubit.state.period,
        onChanged: (CsvExportPeriod? p) => Navigator.of(ctx).pop(p),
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
            for (final CsvExportPeriod p in CsvExportPeriod.values)
              RadioListTile<CsvExportPeriod>(
                value: p,
                title: Text(csvPeriodOption(l, p)),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    ),
  );
  if (picked == null || !context.mounted) return;
  if (picked != CsvExportPeriod.custom) {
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
