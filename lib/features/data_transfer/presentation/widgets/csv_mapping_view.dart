import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/presentation/widgets/account_picker_sheet.dart';
import '../../domain/csv_text_decoder.dart';
import '../cubit/csv_import_cubit.dart';
import '../cubit/csv_import_state.dart';
import 'csv_column_rows.dart';
import 'csv_file_row.dart';
import 'csv_preview_card.dart';

/// Файл с чипом пресета, счёт по умолчанию, колонки с полями Aqsha и
/// предпросмотр.
class CsvMappingView extends StatelessWidget {
  const CsvMappingView({super.key, required this.state});

  final CsvImportMapping state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final Account account = state.accounts.firstWhere(
      (Account a) => a.id == state.accountId,
      orElse: () => state.accounts.first,
    );
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: <Widget>[
        CsvFileRow(fileName: state.fileName, preset: state.preset),
        if (state.table.encoding == CsvTextEncoding.windows1251)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
            child: Text(
              l.csvImpCp1251,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: context.skin.muted),
            ),
          ),
        const SizedBox(height: 6),
        FormRowsCard(
          rows: <Widget>[
            FormRow(
              label: l.csvImpDefaultAccount,
              value: account.name,
              onTap: () => _pickAccount(context, l),
            ),
          ],
        ),
        FormSectionLabel(l.csvImpColumns),
        CsvColumnRows(state: state),
        FormSectionLabel(l.csvImpPreview),
        CsvPreviewCard(state: state),
      ],
    );
  }

  Future<void> _pickAccount(BuildContext context, AppLocalizations l) async {
    final CsvImportCubit cubit = context.read<CsvImportCubit>();
    final int? id = await showAccountPicker(
      context,
      title: l.csvImpDefaultAccount,
      accounts: state.accounts,
      selectedId: state.accountId,
    );
    if (id != null) cubit.setAccount(id);
  }
}
