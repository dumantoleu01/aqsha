import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/skin_context.dart';
import '../../../core/ui/empty_hint.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/csv_import_cubit.dart';
import 'cubit/csv_import_state.dart';
import 'widgets/csv_import_button.dart';
import 'widgets/csv_mapping_view.dart';

/// «Импорт из CSV»: сразу открывает выбор файла, потом сопоставление
/// колонок, предпросмотр и «Импортировать N записей».
class CsvImportScreen extends StatelessWidget {
  const CsvImportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<CsvImportCubit>(
      create: (_) => getIt<CsvImportCubit>()..pick(),
      child: BlocConsumer<CsvImportCubit, CsvImportState>(
        listenWhen: (CsvImportState a, CsvImportState b) => b is CsvImportDone,
        listener: _done,
        builder: (BuildContext context, CsvImportState state) => Scaffold(
          appBar: AppBar(title: Text(l.dataImportTitle)),
          body: switch (state) {
            final CsvImportChoose s => _Choose(problem: s.problem),
            CsvImportReading() ||
            CsvImportDone() => const Center(child: CircularProgressIndicator()),
            final CsvImportMapping s => CsvMappingView(state: s),
          },
          bottomNavigationBar: switch (state) {
            final CsvImportMapping s => CsvImportButton(state: s),
            _ => null,
          },
        ),
      ),
    );
  }

  void _done(BuildContext context, CsvImportState state) {
    if (state is! CsvImportDone) return;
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

  final CsvImportProblem? problem;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String? error = switch (problem) {
      CsvImportProblem.unreadable => l.csvImpUnreadable,
      CsvImportProblem.noAccount => l.csvImpNoAccount,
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
            onPressed: () => context.read<CsvImportCubit>().pick(),
            icon: const Icon(Icons.file_open_outlined),
            label: Text(l.dataImportPick),
          ),
        ),
      ],
    );
  }
}
