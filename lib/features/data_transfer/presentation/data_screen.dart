import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/skin_context.dart';
import '../../../l10n/app_localizations.dart';
import '../../data_reset/presentation/widgets/reset_data_tile.dart';
import 'cubit/table_export_cubit.dart';
import 'widgets/table_export_card.dart';
import 'widgets/data_card.dart';

/// «Настройки → Данные» (E2): экспорт в Excel и CSV, импорт, резервная
/// копия.
class DataScreen extends StatelessWidget {
  const DataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<TableExportCubit>(
      create: (_) => getIt<TableExportCubit>(),
      child: Scaffold(
        appBar: AppBar(title: Text(l.setData)),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
          children: <Widget>[
            const TableExportCard(),
            DataCard(
              icon: Icons.upload_rounded,
              title: l.dataImportTitle,
              subtitle: l.dataImportHint,
              child: _ImportBody(text: l.csvImpHint, action: l.dataImportPick),
            ),
            DataCard(
              icon: Icons.cloud_outlined,
              title: l.bkTitle,
              subtitle: l.dataBackupHint,
              onTap: () => context.push(AppRoutes.backup),
            ),
            const Card(
              margin: EdgeInsets.only(bottom: 12),
              clipBehavior: Clip.antiAlias,
              child: ResetDataTile(),
            ),
          ],
        ),
      ),
    );
  }
}

/// Что подойдёт и «Выбрать файл».
class _ImportBody extends StatelessWidget {
  const _ImportBody({required this.text, required this.action});

  final String text;
  final String action;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          text,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: context.skin.muted),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.tonalIcon(
            onPressed: () => context.push(AppRoutes.tableImport),
            icon: const Icon(Icons.file_open_outlined, size: 18),
            label: Text(action),
          ),
        ),
      ],
    );
  }
}
