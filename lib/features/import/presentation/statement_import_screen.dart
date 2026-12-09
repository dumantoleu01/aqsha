import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/statement_import_store.dart';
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
          <String>[
            l.impImported(state.count),
            if (state.transfers > 0) l.impImportedTransfers(state.transfers),
            if (state.accounts > 0) l.impCreatedAccounts(state.accounts),
          ].join(', '),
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

/// «Импортировать (N)»; с переводами — «Импортировать: операций N,
/// переводов M».
class _ImportButton extends StatelessWidget {
  const _ImportButton({required this.state});

  final StatementImportPreview state;

  @override
  Widget build(BuildContext context) {
    final StatementImportBatch batch = state.batch;
    final int count = batch.entries.length + batch.links.length;
    final AppLocalizations l = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FilledButton.icon(
          onPressed: state.importing || count == 0
              ? null
              : context.read<StatementImportCubit>().importAll,
          icon: const Icon(Icons.download_done),
          label: Text(
            batch.transferCount == 0
                ? l.impImport(count)
                : l.impImportSplit(batch.operationCount, batch.transferCount),
          ),
        ),
      ),
    );
  }
}
