import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/presentation/widgets/account_picker_sheet.dart';
import '../../../categories/domain/category.dart';
import '../../../categories/presentation/widgets/category_picker_sheet.dart';
import '../../domain/transaction.dart';
import '../cubit/transactions_cubit.dart';

// Действия над выбранными операциями: подтверждения, выбор и снекбары.
// Сама логика — в [TransactionsCubit].

/// «Удалено: N» с «Отменить».
void showDeletedSnack(
  BuildContext context,
  TransactionsCubit cubit,
  List<Transaction> deleted,
) {
  if (deleted.isEmpty) return;
  final AppLocalizations l = AppLocalizations.of(context);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(l.txDeleted(deleted.length)),
        action: SnackBarAction(
          label: l.undo,
          onPressed: () => cubit.undoDelete(deleted),
        ),
      ),
    );
}

Future<void> deleteSelected(
  BuildContext context,
  TransactionsCubit cubit,
  int count,
) async {
  final AppLocalizations l = AppLocalizations.of(context);
  final bool ok = await confirmDelete(context, l.txDeleteSelectedTitle(count));
  if (!ok || !context.mounted) return;
  final List<Transaction> deleted = await cubit.deleteSelected();
  if (context.mounted) showDeletedSnack(context, cubit, deleted);
}

Future<void> changeCategoryOfSelected(
  BuildContext context,
  TransactionsCubit cubit,
) async {
  final AppLocalizations l = AppLocalizations.of(context);
  final List<Category> options = await cubit.categoryOptions();
  if (!context.mounted) return;
  if (options.isEmpty) return _snack(context, l.txMixedTypes);
  final int? id = await showCategoryPicker(
    context,
    title: l.npPickCategory,
    categories: options,
  );
  if (id == null) return;
  final int changed = await cubit.setCategoryForSelected(
    options.firstWhere((Category c) => c.id == id),
  );
  if (context.mounted) _snack(context, l.txChanged(changed));
}

Future<void> changeAccountOfSelected(
  BuildContext context,
  TransactionsCubit cubit,
) async {
  final AppLocalizations l = AppLocalizations.of(context);
  final List<Account> options = await cubit.accountOptions();
  if (!context.mounted) return;
  final int? id = await showAccountPicker(
    context,
    title: l.txPickAccount,
    accounts: options,
  );
  if (id == null) return;
  final int changed = await cubit.setAccountForSelected(id);
  if (context.mounted) _snack(context, l.txChanged(changed));
}

/// Диалог «Удалить …?»; `true` — подтвердили.
Future<bool> confirmDelete(BuildContext context, String title) async {
  final AppLocalizations l = AppLocalizations.of(context);
  final bool? ok = await showDialog<bool>(
    context: context,
    builder: (BuildContext ctx) => AlertDialog(
      title: Text(title),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(ctx).colorScheme.error,
            foregroundColor: Theme.of(ctx).colorScheme.onError,
          ),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l.delete),
        ),
      ],
    ),
  );
  return ok ?? false;
}

void _snack(BuildContext context, String text) => ScaffoldMessenger.of(context)
  ..hideCurrentSnackBar()
  ..showSnackBar(SnackBar(content: Text(text)));
