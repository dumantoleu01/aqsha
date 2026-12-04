import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../domain/transaction_list_item.dart';
import '../cubit/transactions_cubit.dart';

/// Строка операции: значок категории, название, счёт и сумма со знаком;
/// смахивание влево удаляет.
///
/// [inCard] — строка внутри карточки дня (новые стили): поля уже, значок
/// меньше. Без него — строка «Классики».
class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.item,
    required this.lang,
    this.inCard = false,
  });

  final TransactionListItem item;
  final String lang;
  final bool inCard;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final SkinTokens skin = context.skin;
    final Color amountColor = item.isExpense ? skin.expense : skin.income;
    final String sign = item.isExpense ? '− ' : '+ ';

    return Dismissible(
      key: ValueKey<int>(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        color: scheme.errorContainer,
        padding: const EdgeInsets.only(right: 20),
        child: Icon(Icons.delete, color: scheme.onErrorContainer),
      ),
      confirmDismiss: (_) async {
        await context.read<TransactionsCubit>().delete(item.id);
        return true;
      },
      child: ListTile(
        contentPadding: inCard
            ? const EdgeInsets.symmetric(horizontal: 12)
            : null,
        leading: CategoryAvatar(
          iconCodePoint: item.categoryIconCodePoint,
          colorValue: item.categoryColorValue,
          size: inCard ? 36 : 40,
          iconSize: inCard ? 20 : 24,
          fallback: scheme.primary,
        ),
        title: Text(item.title(lang)),
        subtitle: Text(item.accountName),
        trailing: Text(
          '$sign${item.amount.format()}',
          style: skin.amount(
            Theme.of(context).textTheme.titleMedium!.copyWith(
              color: amountColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
