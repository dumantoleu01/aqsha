import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/export_format.dart';
import '../table_labels.dart';
import '../workbook_label_texts.dart';
import '../cubit/table_export_cubit.dart';
import '../cubit/table_export_state.dart';
import 'table_period_sheet.dart';
import 'data_card.dart';

/// «Экспорт»: формат (Excel — все данные, CSV — только операции), чип
/// периода и «Сохранить».
class TableExportCard extends StatelessWidget {
  const TableExportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocConsumer<TableExportCubit, TableExportState>(
      listenWhen: (TableExportState a, TableExportState b) =>
          b.outcome != null && a.outcome != b.outcome,
      listener: _showOutcome,
      builder: (BuildContext context, TableExportState state) => DataCard(
        icon: Icons.download_rounded,
        title: l.dataExportTitle,
        subtitle: state.format == ExportFormat.xlsx
            ? l.dataExportHint
            : l.dataExportHintCsv,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _FormatSwitch(format: state.format),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Flexible(child: _PeriodChip(state: state)),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: state.busy ? null : () => _export(context),
                  child: Text(l.dataExportSave),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _export(BuildContext context) {
    final String lang = Localizations.localeOf(context).languageCode;
    context.read<TableExportCubit>().export(
      workbookLabels(AppLocalizations.of(context), lang),
    );
  }

  void _showOutcome(BuildContext context, TableExportState state) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String? text = switch (state.outcome) {
      TableExportOutcome.saved => l.dataExported(state.exported),
      TableExportOutcome.empty => l.dataExportEmpty,
      TableExportOutcome.failed => l.dataExportFailed,
      TableExportOutcome.cancelled || null => null,
    };
    if (text != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
    }
    context.read<TableExportCubit>().outcomeShown();
  }
}

/// «Excel · CSV».
class _FormatSwitch extends StatelessWidget {
  const _FormatSwitch({required this.format});

  final ExportFormat format;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<ExportFormat>(
      showSelectedIcon: false,
      segments: const <ButtonSegment<ExportFormat>>[
        ButtonSegment<ExportFormat>(
          value: ExportFormat.xlsx,
          icon: Icon(Icons.grid_on_rounded, size: 18),
          label: Text('Excel'),
        ),
        ButtonSegment<ExportFormat>(
          value: ExportFormat.csv,
          icon: Icon(Icons.notes_rounded, size: 18),
          label: Text('CSV'),
        ),
      ],
      selected: <ExportFormat>{format},
      onSelectionChanged: (Set<ExportFormat> picked) =>
          context.read<TableExportCubit>().setFormat(picked.first),
    );
  }
}

/// «2026 год ▾» — выбор периода.
class _PeriodChip extends StatelessWidget {
  const _PeriodChip({required this.state});

  final TableExportState state;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TableExportCubit cubit = context.read<TableExportCubit>();
    final String label = tablePeriodChip(
      AppLocalizations.of(context),
      state,
      today: cubit.today,
      lang: Localizations.localeOf(context).languageCode,
    );
    return Material(
      color: skin.surface2,
      borderRadius: BorderRadius.circular(99),
      child: InkWell(
        borderRadius: BorderRadius.circular(99),
        onTap: () => showTablePeriodSheet(context, cubit),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: skin.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(Icons.expand_more_rounded, size: 18, color: skin.muted),
            ],
          ),
        ),
      ),
    );
  }
}
