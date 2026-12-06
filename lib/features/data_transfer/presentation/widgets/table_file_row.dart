import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/pill_label.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/import_table.dart';
import '../../domain/table_columns.dart';
import '../table_labels.dart';

/// Плашка файла: значок, имя и чип узнанного формата («Monefy»).
class TableFileRow extends StatelessWidget {
  const TableFileRow({
    super.key,
    required this.fileName,
    required this.preset,
    this.format = TableFileFormat.csv,
  });

  final String fileName;
  final TablePreset preset;
  final TableFileFormat format;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: skin.surface2,
        borderRadius: BorderRadius.circular(skin.controlRadius),
      ),
      child: Row(
        children: <Widget>[
          Icon(Icons.description_outlined, size: 18, color: skin.muted),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              fileName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: skin.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
          PillLabel(
            text: tablePresetLabel(
              AppLocalizations.of(context),
              preset,
              format: format,
            ),
            background: skin.accentContainer,
            foreground: skin.onAccentContainer,
          ),
        ],
      ),
    );
  }
}
