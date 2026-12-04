import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/payments/data/payments_repository_impl.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';

/// БД в памяти с картой, наличными, накопительным счётом и репозиториями
/// платежей — для тестов Cubit'ов фазы D. «Сегодня» — 12 декабря 2026.
class PaymentsTestEnv {
  PaymentsTestEnv._(this.db);

  final AppDatabase db;
  late final PaymentsRepositoryImpl payments = PaymentsRepositoryImpl(db);
  late final TransactionsRepositoryImpl transactions =
      TransactionsRepositoryImpl(db);
  late final AccountsRepositoryImpl accounts = AccountsRepositoryImpl(db);
  late final CategoriesRepositoryImpl categories = CategoriesRepositoryImpl(db);
  late final int gold;
  late final int cash;
  late final int connection;

  static final DateTime today = DateTime(2026, 12, 12, 9, 41);
  static DateTime clock() => today;

  static Future<PaymentsTestEnv> create() async {
    final PaymentsTestEnv env = PaymentsTestEnv._(
      AppDatabase.forTesting(NativeDatabase.memory()),
    );
    final AppDatabase db = env.db;
    env.gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(
            name: 'Kaspi Gold',
            type: AccountType.card,
            initialBalanceMinor: const Value<int>(12000000),
          ),
        );
    env.cash = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(
            name: 'Наличные',
            type: AccountType.cash,
            initialBalanceMinor: const Value<int>(2194000),
          ),
        );
    await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(
            name: 'Депозит',
            type: AccountType.savings,
            initialBalanceMinor: const Value<int>(100000000),
          ),
        );
    env.connection = (await db.select(db.categories).get())
        .firstWhere((CategoryRow c) => c.nameRu == 'Связь')
        .id;
    return env;
  }

  /// Ежемесячный платёж с 1 декабря.
  Future<int> monthly(
    String name,
    int day,
    int tenge, {
    int? total,
    int paidBefore = 0,
    PaymentReminder reminder = PaymentReminder.off,
  }) => payments.createPayment(
    RecurringPayment(
      id: 0,
      name: name,
      kind: total == null ? PaymentKind.utility : PaymentKind.installment,
      amountMinor: tenge * 100,
      accountId: gold,
      categoryId: connection,
      schedule: PaymentSchedule.monthly(day),
      startDate: DateTime(2026, 12, 1),
      totalCount: total,
      paidBeforeCount: paidBefore,
      reminder: reminder,
    ),
  );

  Future<int> spend(DateTime date, int tenge, {String? merchant}) =>
      transactions.createTransaction(
        accountId: gold,
        amountMinor: tenge * 100,
        type: EntryType.expense,
        date: date,
        merchant: merchant,
      );

  Future<int> income(DateTime date, int tenge) =>
      transactions.createTransaction(
        accountId: gold,
        amountMinor: tenge * 100,
        type: EntryType.income,
        date: date,
      );
}
