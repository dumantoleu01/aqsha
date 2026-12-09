import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/skin_context.dart';
import '../../../core/ui/empty_hint.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/table_import_cubit.dart';
import 'cubit/table_import_state.dart';
import 'widgets/table_import_button.dart';
import 'widgets/table_mapping_view.dart';

/// «Импорт» Excel или CSV: сразу открывает выбор файла, потом сопоставление
/// колонок, предпросмотр и «Импортировать N записей».
class TableImportScreen extends StatelessWidget {
  const TableImportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<TableImportCubit>(
      create: (_) => getIt<TableImportCubit>()..pick(),
      child: BlocConsumer<TableImportCubit, TableImportState>(
        listenWhen: (TableImportState a, TableImportState b) =>
            b is TableImportDone || b is TableImportStatement,
        listener: _done,
        builder: (BuildContext context, TableImportState state) => Scaffold(
          appBar: AppBar(title: Text(l.dataImportTitle)),
          body: switch (state) {
            final TableImportChoose s => _Choose(problem: s.problem),
            TableImportReading() ||
            TableImportDone() ||
            TableImportStatement() => const Center(
              child: CircularProgressIndicator(),
            ),
            final TableImportMapping s => TableMappingView(state: s),
          },
          bottomNavigationBar: switch (state) {
            final TableImportMapping s => TableImportButton(state: s),
            _ => null,
          },
        ),
      ),
    );
  }

  void _done(BuildContext context, TableImportState state) {
    if (state is TableImportStatement) {
      // PDF — выписка банка: её разбирает импорт выписки.
      context.pushReplacement(AppRoutes.statementImport, extra: state.bytes);
      return;
    }
    if (state is! TableImportDone) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context).impImported(state.count)),
      ),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.data);
    }
  }
}

/// Файл не выбран: что подойдёт, что пошло не так и «Выбрать файл».
class _Choose extends StatelessWidget {
  const _Choose({required this.problem});

  final TableImportProblem? problem;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String? error = switch (problem) {
      TableImportProblem.unreadable => l.csvImpUnreadable,
      TableImportProblem.noAccount => l.csvImpNoAccount,
      TableImportProblem.legacyXls => l.impXlsLegacy,
      TableImportProblem.encrypted => l.impXlsxEncrypted,
      TableImportProblem.tooLarge => l.impXlsxTooLarge,
      null => null,
    };
    return ListView(
      children: <Widget>[
        EmptyHint(icon: Icons.upload_file_outlined, text: l.csvImpHint),
        if (error != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 12, 32, 0),
            child: Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(color: context.skin.error),
            ),
          ),
        const SizedBox(height: 20),
        Center(
          child: FilledButton.icon(
            onPressed: () => context.read<TableImportCubit>().pick(),
            icon: const Icon(Icons.file_open_outlined),
            label: Text(l.dataImportPick),
          ),
        ),
      ],
    );
  }
}
