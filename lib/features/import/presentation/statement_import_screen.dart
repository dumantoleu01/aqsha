import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/statement_import_cubit.dart';
import 'cubit/statement_import_state.dart';
import 'widgets/statement_pick_view.dart';
import 'widgets/statement_preview_list.dart';
import 'widgets/statement_raw_text_view.dart';

/// «Импорт выписки»: выбор PDF банка → строки с галочками и категориями →
/// «Импортировать (N)».
class StatementImportScreen extends StatelessWidget {
  const StatementImportScreen({super.key, this.initialPdf});

  /// PDF, уже выбранный в «Данные → Импорт», — разбирается сразу.
  final Uint8List? initialPdf;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<StatementImportCubit>(
      create: (_) {
        final StatementImportCubit cubit = getIt<StatementImportCubit>();
        final Uint8List? pdf = initialPdf;
        if (pdf != null) cubit.open(pdf);
        return cubit;
      },
      child: BlocConsumer<StatementImportCubit, StatementImportState>(
        listenWhen: (StatementImportState a, StatementImportState b) =>
            b is StatementImportDone,
        listener: _done,
        builder: (BuildContext context, StatementImportState state) => Scaffold(
          appBar: AppBar(title: Text(l.impTitle)),
          body: switch (state) {
            final StatementImportChoose s => StatementPickView(
              problem: s.problem,
            ),
            StatementImportReading() || StatementImportDone() => const Center(
              child: CircularProgressIndicator(),
            ),
            final StatementImportUnrecognized s => StatementRawTextView(
              rawText: s.rawText,
            ),
            final StatementImportPreview s => StatementPreviewList(state: s),
          },
          bottomNavigationBar: switch (state) {
            final StatementImportPreview s => _ImportButton(state: s),
            _ => null,
          },
        ),
      ),
    );
  }

  void _done(BuildContext context, StatementImportState state) {
    if (state is! StatementImportDone) return;
    final AppLocalizations l = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          state.accounts == 0
              ? l.impImported(state.count)
              : l.impImportedAccounts(state.count, state.accounts),
        ),
      ),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/dashboard');
    }
  }
}

/// «Импортировать (N)» — N строк с галочкой.
class _ImportButton extends StatelessWidget {
  const _ImportButton({required this.state});

  final StatementImportPreview state;

  @override
  Widget build(BuildContext context) {
    final int count = state.includedCount;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FilledButton.icon(
          onPressed: state.importing || count == 0
              ? null
              : context.read<StatementImportCubit>().importAll,
          icon: const Icon(Icons.download_done),
          label: Text(AppLocalizations.of(context).impImport(count)),
        ),
      ),
    );
  }
}
