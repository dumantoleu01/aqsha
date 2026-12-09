import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/category_visuals.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/domain/category.dart';
import '../../domain/statement_row.dart';

/// Строка выписки: галочка, описание, «уже есть», категория и сумма.
class StatementRowTile extends StatelessWidget {
  const StatementRowTile({
    super.key,
    required this.row,
    required this.categories,
    required this.onIncluded,
    required this.onCategory,
  });

  final StatementRow row;
  final List<Category> categories;
  final ValueChanged<bool> onIncluded;
  final ValueChanged<int?> onCategory;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final bool expense = row.entry.isExpense;
    return Opacity(
      opacity: row.include ? 1 : 0.5,
      child: ListTile(
        leading: Checkbox(
          value: row.include,
          onChanged: (bool? v) => onIncluded(v ?? false),
        ),
        title: Text(
          row.entry.description,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Row(
          children: <Widget>[
            if (row.isDuplicate)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  '• ${l.impDuplicate}',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            Flexible(child: _categoryPicker(context, l)),
          ],
        ),
        trailing: Text(
          '${expense ? '− ' : '+ '}${row.entry.amount.format()}',
          style: skin.amount(
            TextStyle(
              color: expense ? skin.expense : skin.income,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _categoryPicker(BuildContext context, AppLocalizations l) {
    final String lang = Localizations.localeOf(context).languageCode;
    return DropdownButton<int?>(
      value: row.categoryId,
      isDense: true,
      isExpanded: true,
      hint: Text(l.fieldCategory),
      items: <DropdownMenuItem<int?>>[
        DropdownMenuItem<int?>(child: Text('— ${l.fieldCategory}')),
        for (final Category c in categories)
          if (c.type == row.entry.type)
            DropdownMenuItem<int?>(
              value: c.id,
              child: Row(
                children: <Widget>[
                  Icon(
                    CategoryVisuals.iconFromCodePoint(c.iconCodePoint),
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Flexible(child: Text(c.localizedName(lang))),
                ],
              ),
            ),
      ],
      onChanged: onCategory,
    );
  }
}
