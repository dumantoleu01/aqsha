import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/csv_import_preview.dart';
import '../cubit/csv_import_cubit.dart';
import '../cubit/csv_import_state.dart';

/// «Импортировать N записей» внизу экрана; пока нечего — неактивна.
class CsvImportButton extends StatelessWidget {
  const CsvImportButton({super.key, required this.state});

  final CsvImportMapping state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final CsvImportPreview? preview = state.preview;
    final int count = preview?.toImport.length ?? 0;
    final bool enabled = count > 0 && !state.importing;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(0, 50)),
          onPressed: enabled
              ? () => context.read<CsvImportCubit>().importAll()
              : null,
          child: Text(
            !state.ready
                ? l.csvImpNeedFields
                : preview != null && count == 0
                ? l.csvImpNothing
                : l.csvImpRun(count),
          ),
        ),
      ),
    );
  }
}
