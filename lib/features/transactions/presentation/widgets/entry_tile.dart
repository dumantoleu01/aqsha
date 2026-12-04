import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/highlighted_text.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../domain/transaction_list_item.dart';
import 'entry_labels.dart';
import 'select_circle.dart';

/// Строка записи: значок категории, заголовок (заметка → место →
/// категория), подпись «категория · счёт · источник» и сумма со знаком.
/// Перевод — значок и сумма нейтральные, без знака.
///
/// [highlight] — подсветить совпадения поиска; [withDate] — число в
/// подписи. [inCard] — строка внутри карточки дня: поля уже, значок
/// меньше. [selecting] — слева кружок выбора.
class EntryTile extends StatelessWidget {
  const EntryTile({
    super.key,
    required this.item,
    required this.lang,
    this.onTap,
    this.onLongPress,
    this.inCard = false,
    this.selecting = false,
    this.selected = false,
    this.highlight = '',
    this.withDate = false,
  });

  final TransactionListItem item;
  final String lang;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool inCard;
  final bool selecting;
  final bool selected;
  final String highlight;
  final bool withDate;

  @override
  Widget build(BuildContext context) {
    final String subtitle = entrySubtitle(
      AppLocalizations.of(context),
      item,
      lang,
      withDate: withDate,
    );
    return ListTile(
      contentPadding: inCard
          ? const EdgeInsets.symmetric(horizontal: 12)
          : null,
      tileColor: selected ? context.skin.accent.withValues(alpha: 0.10) : null,
      onTap: onTap,
      onLongPress: onLongPress,
      leading: _Leading(
        item: item,
        inCard: inCard,
        selecting: selecting,
        selected: selected,
      ),
      title: HighlightedText(text: item.title(lang), query: highlight),
      subtitle: HighlightedText(
        text: subtitle,
        query: highlight,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: context.skin.muted),
      ),
      trailing: EntryAmount(item: item),
    );
  }
}

/// Кружок выбора (в режиме выбора) и значок категории или перевода.
class _Leading extends StatelessWidget {
  const _Leading({
    required this.item,
    required this.inCard,
    required this.selecting,
    required this.selected,
  });

  final TransactionListItem item;
  final bool inCard;
  final bool selecting;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final Widget avatar = CategoryAvatar(
      iconCodePoint: item.categoryIconCodePoint,
      colorValue: item.isTransfer ? null : item.categoryColorValue,
      icon: item.isTransfer ? Icons.swap_horiz : null,
      size: inCard ? 36 : 40,
      iconSize: inCard ? 20 : 24,
      fallback: item.isTransfer
          ? context.skin.muted
          : Theme.of(context).colorScheme.primary,
    );
    if (!selecting) return avatar;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SelectCircle(selected: selected),
        const SizedBox(width: 10),
        avatar,
      ],
    );
  }
}

/// Сумма записи: расход «−» и доход «+» своими цветами, перевод — без знака.
class EntryAmount extends StatelessWidget {
  const EntryAmount({super.key, required this.item});

  final TransactionListItem item;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final Color color = item.isTransfer
        ? skin.ink
        : (item.isExpense ? skin.expense : skin.income);
    final String text = item.isTransfer
        ? item.amount.format()
        : '${item.isExpense ? '− ' : '+ '}${item.amount.format()}';
    return Text(
      text,
      style: skin.amount(
        Theme.of(context).textTheme.titleMedium!.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
