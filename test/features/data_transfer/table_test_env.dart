import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/data_transfer/data/drift_table_import_store.dart';
import 'package:aqsha/features/data_transfer/domain/find_table_duplicates.dart';
import 'package:aqsha/features/data_transfer/domain/import_table_entries.dart';
import 'package:aqsha/features/data_transfer/domain/preview_table_import.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';

/// БД в памяти со стартовыми категориями и счетами «Kaspi Gold»,
/// «Наличные», «Депозит» — для экспорта и импорта CSV и Excel.
class TableTestEnv {
  TableTestEnv._(this.db);

  final AppDatabase db;
  late final TransactionsRepositoryImpl transactions =
      TransactionsRepositoryImpl(db);
  late final AccountsRepositoryImpl accounts = AccountsRepositoryImpl(db);
  late final CategoriesRepositoryImpl categories = CategoriesRepositoryImpl(db);
  late final PreviewTableImport preview = PreviewTableImport(
    accounts,
    categories,
    FindTableDuplicates(transactions),
  );
  late final ImportTableEntries import = ImportTableEntries(
    DriftTableImportStore(db),
  );
  late final int gold;
  late final int cash;
  late final int deposit;

  static Future<TableTestEnv> create() async {
    final TableTestEnv env = TableTestEnv._(
      AppDatabase.forTesting(NativeDatabase.memory()),
    );
    Future<int> account(String name, AccountType type) => env.db
        .into(env.db.accounts)
        .insert(
          AccountsCompanion.insert(
            name: name,
            type: type,
            initialBalanceMinor: const Value<int>(0),
          ),
        );
    env.gold = await account('Kaspi Gold', AccountType.card);
    env.cash = await account('Наличные', AccountType.cash);
    env.deposit = await account('Депозит', AccountType.savings);
    return env;
  }

  /// Id стартовой категории по русскому имени.
  Future<int> category(String nameRu) async =>
      (await db.select(db.categories).get())
          .firstWhere((CategoryRow c) => c.nameRu == nameRu)
          .id;

  /// Все подтверждённые операции 2026 года.
  Future<List<TransactionListItem>> year2026() => transactions
      .watchTransactionsBetween(DateTime(2026), DateTime(2027))
      .first;
}
