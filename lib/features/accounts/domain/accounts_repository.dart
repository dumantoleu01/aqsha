import '../../../core/enums.dart';
import 'account.dart';
import 'account_usage.dart';

/// Контракт доступа к счетам (реализация — в слое data).
abstract interface class AccountsRepository {
  /// Поток активных счетов с уже посчитанным текущим балансом.
  Stream<List<Account>> watchAccounts();

  /// Поток архивных счетов (с балансом) — для секции «Архив».
  Stream<List<Account>> watchArchivedAccounts();

  /// Счёт по id, в том числе архивный; `null` — нет такого.
  Future<Account?> findAccount(int id);

  /// Активный счёт с последними цифрами [digits]; `null` — нет такого.
  Future<Account?> findByLastDigits(String digits);

  /// Остаток счёта [accountId] до даты [date] — без операций этого дня и
  /// позже (стартовый + подтверждённые раньше [date]).
  Future<int> balanceBefore(int accountId, DateTime date);

  Future<int> createAccount({
    required String name,
    required AccountType type,
    required String currency,
    required int initialBalanceMinor,
    int? iconCodePoint,
    int? colorValue,
    String? lastDigits,
  });

  /// Сохраняет имя, тип, валюту, стартовый остаток, цифры, вид и порядок
  /// (архивность меняется только [archiveAccount] / [restoreAccount]).
  Future<void> updateAccount(Account account);

  Future<void> archiveAccount(int id);

  Future<void> restoreAccount(int id);

  /// Сколько операций, переводов с другими счетами и платежей у счёта [id].
  Future<AccountUsage> accountUsage(int id);

  /// Удаляет счёт [id] с его операциями одной транзакцией. Переводы с
  /// другими счетами становятся у них обычным расходом или доходом (их
  /// остаток не меняется), регулярные платежи переходят на [heirId],
  /// отметки «оплачено» остаются без операции.
  Future<void> deleteAccount(int id, {required int heirId});
}
