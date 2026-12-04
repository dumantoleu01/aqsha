import '../../accounts/domain/account.dart';
import '../../accounts/domain/accounts_repository.dart';
import '../../categories/domain/categories_repository.dart';
import '../../categories/domain/category.dart';
import 'transaction.dart';

// Выбор в форме правки: архивные счета и категория самой операции остаются
// среди вариантов — правка их не теряет.

/// [active] + архивные счета операции [t] (со счёта и на счёт).
Future<List<Account>> accountsForEdit(
  Transaction t,
  List<Account> active,
  AccountsRepository accounts,
) async {
  final List<Account> result = <Account>[...active];
  for (final int? id in <int?>{t.accountId, t.transferAccountId}) {
    if (id == null || result.any((Account a) => a.id == id)) continue;
    final Account? archived = await accounts.findAccount(id);
    if (archived != null) result.add(archived);
  }
  return result;
}

/// [active] + категория [categoryId], если она в архиве.
Future<List<Category>> categoriesForEdit(
  int? categoryId,
  List<Category> active,
  CategoriesRepository categories,
) async {
  if (categoryId == null || active.any((Category c) => c.id == categoryId)) {
    return active;
  }
  final Category? archived = await categories.findCategory(categoryId);
  return archived == null ? active : <Category>[...active, archived];
}
