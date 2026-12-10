import 'dart:io';
import 'dart:typed_data';

import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/import/data/bank_statement_parser.dart';
import 'package:aqsha/features/import/data/drift_statement_import_store.dart';
import 'package:aqsha/features/import/domain/find_import_duplicates.dart';
import 'package:aqsha/features/import/domain/find_opening_fix.dart';
import 'package:aqsha/features/import/domain/find_transfer_counterparts.dart';
import 'package:aqsha/features/import/domain/preview_statement_import.dart';
import 'package:aqsha/features/import/domain/statement_file_gateway.dart';
import 'package:aqsha/features/import/domain/statement_text_reader.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';

/// Выписка Freedom в раскладке настоящего PDF (8 строк в тенге).
final String freedomText = File(
  'test/fixtures/statements/freedom_real_layout.txt',
).readAsStringSync();

/// Байты, которые сойдут за PDF: начинаются с `%PDF`.
final Uint8List fakePdf = Uint8List.fromList('%PDF-1.5\n…'.codeUnits);

/// Окно выбора файла без системы: что «выберут» — задаёт тест.
class FakeStatementFileGateway implements StatementFileGateway {
  FakeStatementFileGateway({this.picked, this.error});

  Uint8List? picked;
  StatementFileException? error;

  @override
  Future<Uint8List?> pick() async {
    final StatementFileException? e = error;
    if (e != null) throw e;
    return picked;
  }
}

/// «Текст PDF» — любой, какой задаст тест.
class FakeStatementTextReader implements StatementTextReader {
  FakeStatementTextReader(this.text);

  String text;

  @override
  String extractFromPdf(Uint8List bytes) => text;
}

/// БД в памяти со стартовыми категориями и счетами «Freedom» (карта
/// ••0000, как в [freedomText]) и «Наличные».
class StatementTestEnv {
  StatementTestEnv._(this.db);

  final AppDatabase db;
  late final TransactionsRepositoryImpl transactions =
      TransactionsRepositoryImpl(db);
  late final AccountsRepositoryImpl accounts = AccountsRepositoryImpl(db);
  late final CategoriesRepositoryImpl categories = CategoriesRepositoryImpl(db);
  late final DriftStatementImportStore store = DriftStatementImportStore(db);
  late final MerchantRulesRepositoryImpl merchantRules =
      MerchantRulesRepositoryImpl(db);
  late final PreviewStatementImport preview = PreviewStatementImport(
    BankStatementParser(),
    FindImportDuplicates(transactions),
    FindTransferCounterparts(transactions),
    FindOpeningFix(accounts),
    merchantRules,
  );
  final FakeStatementFileGateway files = FakeStatementFileGateway(
    picked: fakePdf,
  );
  final FakeStatementTextReader reader = FakeStatementTextReader(freedomText);
  late final int freedom;
  late final int cash;

  static Future<StatementTestEnv> create({bool withAccounts = true}) async {
    final StatementTestEnv env = StatementTestEnv._(
      AppDatabase.forTesting(NativeDatabase.memory()),
    );
    if (!withAccounts) return env;
    env.freedom = await env.account('Freedom', lastDigits: '0000');
    env.cash = await env.account('Наличные', type: AccountType.cash);
    return env;
  }

  Future<int> account(
    String name, {
    AccountType type = AccountType.card,
    String? lastDigits,
    bool archived = false,
  }) => db
      .into(db.accounts)
      .insert(
        AccountsCompanion.insert(
          name: name,
          type: type,
          initialBalanceMinor: const Value<int>(0),
          lastDigits: Value<String?>(lastDigits),
          isArchived: Value<bool>(archived),
        ),
      );

  StatementImportCubit cubit() =>
      StatementImportCubit(files, reader, preview, accounts, categories, store);

  /// Id стартовой категории по русскому имени.
  Future<int> category(String nameRu) async =>
      (await db.select(db.categories).get())
          .firstWhere((CategoryRow c) => c.nameRu == nameRu)
          .id;

  /// Все записанные операции, как они лежат в базе.
  Future<List<TransactionRow>> rows() => db.select(db.transactions).get();
}
