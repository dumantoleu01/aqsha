import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/table_columns.dart';
import '../cubit/table_import_cubit.dart';
import '../cubit/table_import_state.dart';
import 'table_field_pill.dart';

/// Колонки файла: имя и пример значения → «Поле Aqsha».
class TableColumnRows extends StatelessWidget {
  const TableColumnRows({super.key, required this.state});

  final TableImportMapping state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextStyle? head = Theme.of(context).textTheme.labelSmall?.copyWith(
      color: skin.muted,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
    );
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 10, 6),
        child: Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(l.csvImpColumn.toUpperCase(), style: head),
                ),
                SizedBox(
                  width: TableFieldPill.width,
                  child: Text(l.csvImpField.toUpperCase(), style: head),
                ),
              ],
            ),
            for (final (int i, String header)
                in state.table.headers.indexed) ...<Widget>[
              const Divider(height: 1),
              _ColumnRow(
                header: header,
                sample: state.table.sample(i),
                field: i < state.fields.length
                    ? state.fields[i]
                    : TableField.skip,
                onChanged: (TableField f) =>
                    context.read<TableImportCubit>().setField(i, f),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ColumnRow extends StatelessWidget {
  const _ColumnRow({
    required this.header,
    required this.sample,
    required this.field,
    required this.onChanged,
  });

  final String header;
  final String sample;
  final TableField field;
  final ValueChanged<TableField> onChanged;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  header.isEmpty ? '—' : header,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodyMedium?.copyWith(
                    color: skin.ink,
                    fontFamily: 'Menlo',
                    fontFamilyFallback: const <String>['monospace'],
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                ),
                Text(
                  sample,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(color: skin.muted),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Icon(Icons.east_rounded, size: 16, color: skin.muted),
          ),
          TableFieldPill(field: field, onChanged: onChanged),
        ],
      ),
    );
  }
}
