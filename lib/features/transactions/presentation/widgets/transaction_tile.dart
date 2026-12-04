import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../domain/transaction.dart';
import '../../domain/transaction_list_item.dart';
import '../cubit/transactions_cubit.dart';
import 'bulk_actions.dart';
import 'select_circle.dart';

/// Строка операции: значок категории, название, счёт и сумма со знаком.
/// Тап — правка, долгий тап — режим выбора, смахивание влево — удалить
/// (с «Отменить»). В режиме выбора тап отмечает строку.
///
/// Перевод — «со счёта → на счёт», значок и сумма нейтральные, без знака.
///
/// [inCard] — строка внутри карточки дня (новые стили): поля уже, значок
/// меньше. Без него — строка «Классики».
class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.item,
    required this.lang,
    this.inCard = false,
    this.selecting = false,
    this.selected = false,
  });

  final TransactionListItem item;
  final String lang;
  final bool inCard;

  /// Идёт выбор: тап отмечает, смахивание выключено.
  final bool selecting;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TransactionsCubit cubit = context.read<TransactionsCubit>();
    return Dismissible(
      key: ValueKey<int>(item.id),
      direction: selecting
          ? DismissDirection.none
          : DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        color: scheme.errorContainer,
        padding: const EdgeInsets.only(right: 20),
        child: Icon(Icons.delete, color: scheme.onErrorContainer),
      ),
      confirmDismiss: (_) async {
        final List<Transaction> deleted = await cubit.delete(item.id);
        if (context.mounted) showDeletedSnack(context, cubit, deleted);
        return true;
      },
      child: ListTile(
        contentPadding: inCard
            ? const EdgeInsets.symmetric(horizontal: 12)
            : null,
        tileColor: selected
            ? context.skin.accent.withValues(alpha: 0.10)
            : null,
        onTap: selecting
            ? () => cubit.toggle(item.id)
            : () => context.push('/transactions/${item.id}'),
        onLongPress: () => cubit.toggle(item.id),
        leading: _Leading(
          item: item,
          inCard: inCard,
          selecting: selecting,
          selected: selected,
        ),
        title: Text(
          item.title(lang),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          item.isTransfer
              ? item.note ?? AppLocalizations.of(context).entryTransfer
              : item.accountName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: _Amount(item: item),
      ),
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

/// Сумма: расход «−» и доход «+» своими цветами, перевод — без знака.
class _Amount extends StatelessWidget {
  const _Amount({required this.item});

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
