import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/table_import_preview.dart';
import '../../domain/table_import_store.dart';
import '../table_labels.dart';
import '../cubit/table_import_state.dart';

/// «Что получится»: строк в файле, что пропустим и почему, какие счета
/// и категории появятся; своя книга не за всё время — предупреждение.
class TablePreviewCard extends StatelessWidget {
  const TablePreviewCard({super.key, required this.state});

  final TableImportMapping state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TableImportPreview? preview = state.preview;
    final String? skipped = preview == null
        ? null
        : tableSkippedText(l, preview.skipped);
    final String lang = Localizations.localeOf(context).languageCode;
    final List<String> accounts = <String>[
      for (final PlannedAccount a
          in preview?.plannedAccounts ?? <PlannedAccount>[])
        a.name,
    ];
    final List<String> created = <String>[
      for (final PlannedCategory c
          in preview?.plannedCategories ?? <PlannedCategory>[])
        lang == 'kk' ? c.nameKk : c.nameRu,
      ...?preview?.newCategoryNames,
    ];
    final List<(String, Color)> lines = <(String, Color)>[
      (l.csvImpRows(state.table.rows.length), skin.ink),
      if (!state.ready) (l.csvImpNeedFields, skin.error),
      if (preview?.partialWorkbook ?? false) (l.impPeriodWarning, skin.error),
      if (skipped != null) (l.csvImpSkipped(skipped), skin.muted),
      if (accounts.isNotEmpty)
        (l.impNewAccounts(accounts.join(', ')), skin.muted),
      if (created.isNotEmpty)
        (l.csvImpNewCategories(created.join(', ')), skin.muted),
    ];
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            for (final (int i, (String line, Color color)) in lines.indexed)
              Padding(
                padding: EdgeInsets.only(top: i == 0 ? 0 : 6),
                child: Text(
                  line,
                  style: (i == 0 ? text.bodyMedium : text.bodySmall)?.copyWith(
                    color: color,
                    fontWeight: i == 0 ? FontWeight.w600 : null,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
