import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../cubit/statement_import_cubit.dart';
import '../cubit/statement_import_state.dart';
import 'statement_row_tile.dart';

/// Предпросмотр: в какой счёт и строки выписки.
class StatementPreviewList extends StatelessWidget {
  const StatementPreviewList({super.key, required this.state});

  final StatementImportPreview state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final StatementImportCubit cubit = context.read<StatementImportCubit>();
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: DropdownButtonFormField<int>(
            initialValue: state.accountId,
            decoration: InputDecoration(
              labelText: l.fieldAccount,
              border: const OutlineInputBorder(),
            ),
            items: <DropdownMenuItem<int>>[
              for (final Account a in state.accounts)
                DropdownMenuItem<int>(value: a.id, child: Text(a.name)),
            ],
            onChanged: (int? id) {
              if (id != null) cubit.setAccount(id);
            },
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: state.rows.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (BuildContext context, int i) => StatementRowTile(
              row: state.rows[i],
              categories: state.categories,
              onIncluded: (bool include) => cubit.setIncluded(i, include),
              onCategory: (int? id) => cubit.setCategory(i, id),
            ),
          ),
        ),
      ],
    );
  }
}
