import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../domain/transaction_list_item.dart';
import '../cubit/transactions_cubit.dart';
import 'entry_tile.dart';

/// Запись в ленте «Операций»: тап — правка, долгий тап — режим выбора; в
/// режиме выбора тап отмечает строку. Смахивания нет — влево-вправо
/// листаются месяцы.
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
  final bool selecting;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final TransactionsCubit cubit = context.read<TransactionsCubit>();
    return EntryTile(
      item: item,
      lang: lang,
      inCard: inCard,
      selecting: selecting,
      selected: selected,
      onTap: selecting
          ? () => cubit.toggle(item.id)
          : () => context.push(AppRoutes.entry(item.id)),
      onLongPress: () => cubit.toggle(item.id),
    );
  }
}
