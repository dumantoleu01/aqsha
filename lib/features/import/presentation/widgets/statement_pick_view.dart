import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../cubit/statement_import_cubit.dart';
import '../cubit/statement_import_state.dart';

/// PDF не выбран: подсказка, что пошло не так в прошлый раз, «Выбрать PDF».
class StatementPickView extends StatelessWidget {
  const StatementPickView({super.key, this.problem});

  final StatementImportProblem? problem;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String? error = switch (problem) {
      StatementImportProblem.notPdf => l.impEmpty,
      StatementImportProblem.noAccount => l.csvImpNoAccount,
      StatementImportProblem.unreadable => l.impFileError,
      null => null,
    };
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.picture_as_pdf_outlined, size: 64),
            const SizedBox(height: 16),
            Text(l.impHint, textAlign: TextAlign.center),
            if (error != null) ...<Widget>[
              const SizedBox(height: 16),
              Text(
                error,
                textAlign: TextAlign.center,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: context.read<StatementImportCubit>().pick,
              icon: const Icon(Icons.upload_file),
              label: Text(l.impPickFile),
            ),
          ],
        ),
      ),
    );
  }
}
