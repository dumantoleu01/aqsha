import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../csv_labels.dart';
import '../cubit/csv_export_cubit.dart';
import '../cubit/csv_export_state.dart';
import 'csv_period_sheet.dart';
import 'data_card.dart';

/// «Экспорт в CSV»: чип периода и «Сохранить CSV».
class CsvExportCard extends StatelessWidget {
  const CsvExportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocConsumer<CsvExportCubit, CsvExportState>(
      listenWhen: (CsvExportState a, CsvExportState b) =>
          b.outcome != null && a.outcome != b.outcome,
      listener: _showOutcome,
      builder: (BuildContext context, CsvExportState state) => DataCard(
        icon: Icons.download_rounded,
        title: l.dataExportTitle,
        subtitle: l.dataExportHint,
        child: Row(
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
      ),
    );
  }

  void _export(BuildContext context) {
    final String lang = Localizations.localeOf(context).languageCode;
    context.read<CsvExportCubit>().export(
      csvExportLabels(AppLocalizations.of(context), lang),
    );
  }

  void _showOutcome(BuildContext context, CsvExportState state) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String? text = switch (state.outcome) {
      CsvExportOutcome.saved => l.dataExported(state.exported),
      CsvExportOutcome.empty => l.dataExportEmpty,
      CsvExportOutcome.failed => l.dataExportFailed,
      CsvExportOutcome.cancelled || null => null,
    };
    if (text != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
    }
    context.read<CsvExportCubit>().outcomeShown();
  }
}

/// «2026 год ▾» — выбор периода.
class _PeriodChip extends StatelessWidget {
  const _PeriodChip({required this.state});

  final CsvExportState state;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final CsvExportCubit cubit = context.read<CsvExportCubit>();
    final String label = csvPeriodChip(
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
        onTap: () => showCsvPeriodSheet(context, cubit),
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
