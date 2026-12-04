import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/domain/category.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../../categories/presentation/widgets/category_picker_sheet.dart';

/// Категории плитками по 4 в ряд: первые семь (выбранная — всегда среди
/// них) и «Ещё» — полный выбор в шторке.
class CategoryTiles extends StatelessWidget {
  const CategoryTiles({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onPick,
  });

  final List<Category> categories;
  final int? selectedId;
  final ValueChanged<int> onPick;

  static const int _visible = 7;

  List<Category> get _shown {
    final List<Category> first = categories.take(_visible).toList();
    final Category? selected = categories
        .where((Category c) => c.id == selectedId)
        .firstOrNull;
    if (selected == null || first.contains(selected)) return first;
    return <Category>[...first.take(_visible - 1), selected];
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    if (categories.isEmpty) return Text(l.txNoCategoriesOfType);
    final String lang = Localizations.localeOf(context).languageCode;
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 0.95,
      children: <Widget>[
        for (final Category c in _shown)
          _Tile(
            name: c.localizedName(lang),
            selected: c.id == selectedId,
            onTap: () => onPick(c.id),
            avatar: CategoryAvatar(
              iconCodePoint: c.iconCodePoint,
              colorValue: c.colorValue,
              size: 44,
              tile: true,
            ),
          ),
        if (categories.length > _visible)
          _Tile(
            name: l.npMore,
            selected: false,
            onTap: () => _more(context, l),
            avatar: CategoryAvatar(
              iconCodePoint: null,
              colorValue: null,
              icon: Icons.more_horiz,
              size: 44,
              fallback: context.skin.muted,
            ),
          ),
      ],
    );
  }

  Future<void> _more(BuildContext context, AppLocalizations l) async {
    final int? id = await showCategoryPicker(
      context,
      title: l.npPickCategory,
      categories: categories,
      selectedId: selectedId,
    );
    if (id != null) onPick(id);
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.name,
    required this.selected,
    required this.onTap,
    required this.avatar,
  });

  final String name;
  final bool selected;
  final VoidCallback onTap;
  final Widget avatar;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    // Кольцо выбора повторяет форму плитки (44 + 2 × 4 = 52).
    final BorderRadius? ring = skin.tileBorderRadius(52);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          DecoratedBox(
            decoration: BoxDecoration(
              shape: ring == null ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: ring,
              border: Border.all(
                color: selected ? skin.accent : Colors.transparent,
                width: 2,
              ),
            ),
            child: Padding(padding: const EdgeInsets.all(2), child: avatar),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: selected ? skin.accent : skin.ink,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
