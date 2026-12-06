import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/capture/data/freedom_push_parser.dart';
import 'package:aqsha/features/capture/data/kaspi_push_parser.dart';
import 'package:aqsha/features/capture/data/source_accounts_repository_impl.dart';
import 'package:aqsha/features/capture/domain/bank_push_parser.dart';
import 'package:aqsha/features/capture/domain/capture_account_resolver.dart';
import 'package:aqsha/features/capture/domain/capture_category_resolver.dart';
import 'package:aqsha/features/capture/domain/captured_entry_parser.dart';
import 'package:aqsha/features/capture/domain/captured_payment.dart';
import 'package:aqsha/features/capture/domain/save_captured_payment.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/native.dart';

/// Настоящие репозитории на in-memory БД — без моков.
class CaptureTestEnv {
  CaptureTestEnv() : db = AppDatabase.forTesting(NativeDatabase.memory()) {
    rules = MerchantRulesRepositoryImpl(db);
    sources = SourceAccountsRepositoryImpl(db);
    accountResolver = CaptureAccountResolver(
      AccountsRepositoryImpl(db),
      sources,
    );
    save = SaveCapturedPayment(
      TransactionsRepositoryImpl(db),
      CapturedEntryParser(<BankPushParser>[
        const KaspiPushParser(),
        const FreedomPushParser(),
      ]),
      accountResolver,
      CaptureCategoryResolver(CategoriesRepositoryImpl(db), rules),
      rules,
    );
  }

  final AppDatabase db;
  late final MerchantRulesRepositoryImpl rules;
  late final SourceAccountsRepositoryImpl sources;
  late final CaptureAccountResolver accountResolver;
  late final SaveCapturedPayment save;

  Future<int> account(String name, AccountType type) => db
      .into(db.accounts)
      .insert(AccountsCompanion.insert(name: name, type: type));

  Future<int> categoryId(String nameRu, EntryType type) async {
    final List<CategoryRow> cats = await db.select(db.categories).get();
    return cats
        .firstWhere((CategoryRow c) => c.nameRu == nameRu && c.type == type)
        .id;
  }

  Future<List<TransactionRow>> transactions() =>
      db.select(db.transactions).get();

  Future<void> dispose() => db.close();
}

/// Оплата «Кошелька» с правдоподобными значениями по умолчанию.
CapturedPayment walletPayment({
  required DateTime createdAt,
  String id = 'A',
  double? amount = 3500,
  String? merchant = 'MAGNUM Cash&Carry',
  int? categoryId,
  bool remember = false,
  CaptureDecider? decidedBy,
  String? note,
}) => CapturedPayment(
  id: id,
  kind: CaptureKind.wallet,
  createdAt: createdAt,
  amount: amount,
  merchant: merchant,
  card: 'Kaspi Gold',
  categoryId: categoryId,
  remember: remember,
  decidedBy: decidedBy,
  note: note,
);
