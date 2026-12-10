import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/category_visuals.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/domain/category.dart';
import '../../domain/statement_row.dart';

/// Строка выписки: галочка, описание, категория и сумма, под ней — «уже
/// есть» у дубля. Сторона
/// перевода ([transferLabel] — «на ••1707», «на Kaspi Gold») — серым, без
/// категории; [transferNote] — под ним вместо описания, галочка — через
/// [onLinked], если задан. [onRelink] — кнопка «Записать переводом» у
/// строки, отвязанной от записи другого счёта.
class StatementRowTile extends StatelessWidget {
  const StatementRowTile({
    super.key,
    required this.row,
    required this.categories,
    required this.onIncluded,
    required this.onCategory,
    this.transferLabel,
    this.transferNote,
    this.onLinked,
    this.onRelink,
  });

  final StatementRow row;
  final List<Category> categories;
  final ValueChanged<bool> onIncluded;
  final ValueChanged<int?> onCategory;
  final String? transferLabel;
  final String? transferNote;
  final ValueChanged<bool>? onLinked;
  final VoidCallback? onRelink;

  @override
  Widget build(BuildContext context) {
    if (transferLabel case final String label) {
      return _transfer(context, label);
    }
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
            Flexible(child: _categoryPicker(context, l)),
            if (onRelink case final VoidCallback relink)
              IconButton(
                icon: const Icon(Icons.swap_horiz, size: 20),
                tooltip: l.impLinkTransfer,
                visualDensity: VisualDensity.compact,
                onPressed: relink,
              ),
          ],
        ),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Text(
              '${expense ? '− ' : '+ '}${row.entry.amount.format()}',
              style: skin.amount(
                TextStyle(
                  color: expense ? skin.expense : skin.income,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (row.isDuplicate)
              Text(
                l.impDuplicate,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// «⇄ на ••1707» с описанием банка под ним; сумма серым.
  Widget _transfer(BuildContext context, String label) {
    final Color muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final bool expense = row.entry.isExpense;
    return Opacity(
      opacity: row.include ? 1 : 0.5,
      child: ListTile(
        leading: Checkbox(
          value: row.include,
          onChanged: (bool? v) => (onLinked ?? onIncluded)(v ?? false),
        ),
        title: Row(
          children: <Widget>[
            Icon(Icons.swap_horiz, size: 18, color: muted),
            const SizedBox(width: 6),
            Flexible(
              child: Text(label, style: TextStyle(color: muted)),
            ),
          ],
        ),
        subtitle: Text(
          transferNote ?? row.entry.description,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Text(
          '${expense ? '− ' : '+ '}${row.entry.amount.format()}',
          style: context.skin.amount(TextStyle(color: muted)),
        ),
      ),
    );
  }

  /// Категория строки. Выбранная — одной строкой с многоточием: у дубля
  /// с крупной суммой на узком экране места мало.
  Widget _categoryPicker(BuildContext context, AppLocalizations l) {
    final String lang = Localizations.localeOf(context).languageCode;
    final List<Category> options = <Category>[
      for (final Category c in categories)
        if (c.type == row.entry.type) c,
    ];
    Widget line(String text) => Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
    return DropdownButton<int?>(
      value: row.categoryId,
      isDense: true,
      isExpanded: true,
      hint: line(l.fieldCategory),
      selectedItemBuilder: (_) => <Widget>[
        line('— ${l.fieldCategory}'),
        for (final Category c in options) line(c.localizedName(lang)),
      ],
      items: <DropdownMenuItem<int?>>[
        DropdownMenuItem<int?>(child: Text('— ${l.fieldCategory}')),
        for (final Category c in options)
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
