import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/table_columns.dart';
import '../table_labels.dart';

/// Выпадающее «Поле Aqsha»: подложка акцента; «Не импортировать» —
/// приглушённо.
class TableFieldPill extends StatelessWidget {
  const TableFieldPill({
    super.key,
    required this.field,
    required this.onChanged,
  });

  /// Ширина колонки полей.
  static const double width = 160;

  final TableField field;
  final ValueChanged<TableField> onChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final bool off = field == TableField.skip;
    final Color ink = off ? skin.muted : skin.onAccentContainer;
    return PopupMenuButton<TableField>(
      initialValue: field,
      onSelected: onChanged,
      tooltip: l.csvImpField,
      itemBuilder: (BuildContext context) => <PopupMenuEntry<TableField>>[
        for (final TableField f in TableField.values)
          PopupMenuItem<TableField>(
            value: f,
            child: Text(tableFieldLabel(l, f)),
          ),
      ],
      child: Container(
        width: width,
        height: 32,
        padding: const EdgeInsets.only(left: 10, right: 4),
        decoration: BoxDecoration(
          color: off ? skin.surface2 : skin.accentContainer,
          borderRadius: BorderRadius.circular(skin.controlRadius.clamp(6, 10)),
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                tableFieldLabel(l, field),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Icon(Icons.expand_more_rounded, size: 18, color: ink),
          ],
        ),
      ),
    );
  }
}
