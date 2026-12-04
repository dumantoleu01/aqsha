import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/csv_columns.dart';
import '../csv_labels.dart';

/// Выпадающее «Поле Aqsha»: подложка акцента; «Не импортировать» —
/// приглушённо.
class CsvFieldPill extends StatelessWidget {
  const CsvFieldPill({super.key, required this.field, required this.onChanged});

  /// Ширина колонки полей.
  static const double width = 160;

  final CsvField field;
  final ValueChanged<CsvField> onChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final bool off = field == CsvField.skip;
    final Color ink = off ? skin.muted : skin.onAccentContainer;
    return PopupMenuButton<CsvField>(
      initialValue: field,
      onSelected: onChanged,
      tooltip: l.csvImpField,
      itemBuilder: (BuildContext context) => <PopupMenuEntry<CsvField>>[
        for (final CsvField f in CsvField.values)
          PopupMenuItem<CsvField>(value: f, child: Text(csvFieldLabel(l, f))),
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
                csvFieldLabel(l, field),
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
