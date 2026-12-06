import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../domain/category.dart';
import 'category_avatar.dart';

/// Полный выбор категории в bottom sheet. `null` — закрыли без выбора.
Future<int?> showCategoryPicker(
  BuildContext context, {
  required String title,
  required List<Category> categories,
  int? selectedId,
}) => showModalBottomSheet<int>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (BuildContext ctx) => _CategoryPicker(
    title: title,
    categories: categories,
    selectedId: selectedId,
  ),
);

class _CategoryPicker extends StatelessWidget {
  const _CategoryPicker({
    required this.title,
    required this.categories,
    required this.selectedId,
  });

  final String title;
  final List<Category> categories;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final String lang = Localizations.localeOf(context).languageCode;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.7,
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Flexible(
              child: GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 92,
                  mainAxisExtent: 92,
                ),
                itemCount: categories.length,
                itemBuilder: (BuildContext context, int i) => _CategoryCell(
                  category: categories[i],
                  name: categories[i].localizedName(lang),
                  selected: categories[i].id == selectedId,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCell extends StatelessWidget {
  const _CategoryCell({
    required this.category,
    required this.name,
    required this.selected,
  });

  final Category category;
  final String name;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    // Рамка выбранной плитки повторяет её форму (46 + 2 × 4 = 54).
    final BorderRadius? ring = context.skin.tileBorderRadius(54);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => Navigator.of(context).pop(category.id),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          DecoratedBox(
            decoration: BoxDecoration(
              shape: ring == null ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: ring,
              border: Border.all(
                color: selected ? scheme.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: CategoryAvatar(
                iconCodePoint: category.iconCodePoint,
                colorValue: category.colorValue,
                size: 46,
                tile: true,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
