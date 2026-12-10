import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/account.dart';
import '../domain/account_usage.dart';
import '../domain/accounts_repository.dart';
import 'account_balance_before.dart';
import 'account_deletion.dart';

@LazySingleton(as: AccountsRepository)
class AccountsRepositoryImpl implements AccountsRepository {
  AccountsRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Account>> watchAccounts() => _watch(archived: false);

  @override
  Stream<List<Account>> watchArchivedAccounts() => _watch(archived: true);

  @override
  Future<Account?> findAccount(int id) async {
    final QueryRow? row = await _select(
      'a.id = ?4',
      Variable.withInt(id),
    ).getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  @override
  Future<Account?> findByLastDigits(String digits) async {
    final QueryRow? row = await _select(
      'a.last_digits = ?4 AND a.is_archived = 0',
      Variable.withString(digits),
    ).getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  @override
  Future<int> balanceBefore(int accountId, DateTime date) =>
      accountBalanceBefore(_db, accountId, date);

  Stream<List<Account>> _watch({required bool archived}) => _select(
    'a.is_archived = ?4',
    Variable.withBool(archived),
  ).watch().map((List<QueryRow> rows) => rows.map(_mapRow).toList());

  /// Счета с текущим балансом: стартовый остаток + подтверждённые операции
  /// счёта (доход «+», расход и перевод со счёта «−») + переводы на него.
  /// [where] — условие на счёт `a` с параметром `?4` = [arg].
  Selectable<QueryRow> _select(String where, Variable<Object> arg) {
    return _db.customSelect(
      'SELECT a.*, (a.initial_balance_minor'
      ' + COALESCE((SELECT SUM(CASE WHEN t.type = ?1'
      '   THEN t.amount_minor ELSE -t.amount_minor END)'
      '   FROM transactions t'
      '   WHERE t.account_id = a.id AND t.status = ?2), 0)'
      ' + COALESCE((SELECT SUM(t.amount_minor) FROM transactions t'
      '   WHERE t.transfer_account_id = a.id AND t.type = ?3'
      '     AND t.status = ?2), 0)'
      ') AS balance '
      'FROM accounts a '
      'WHERE $where '
      'ORDER BY a.sort_order, a.id',
      variables: <Variable<Object>>[
        Variable.withInt(EntryType.income.index),
        Variable.withInt(TransactionStatus.confirmed.index),
        Variable.withInt(EntryType.transfer.index),
        arg,
      ],
      readsFrom: <ResultSetImplementation<dynamic, dynamic>>{
        _db.accounts,
        _db.transactions,
      },
    );
  }

  Account _mapRow(QueryRow r) => Account(
    id: r.read<int>('id'),
    name: r.read<String>('name'),
    type: AccountType.values[r.read<int>('type')],
    currency: r.read<String>('currency'),
    initialBalanceMinor: r.read<int>('initial_balance_minor'),
    balanceMinor: r.read<int>('balance'),
    iconCodePoint: r.readNullable<int>('icon_code_point'),
    colorValue: r.readNullable<int>('color_value'),
    isArchived: r.read<bool>('is_archived'),
    sortOrder: r.read<int>('sort_order'),
    lastDigits: r.readNullable<String>('last_digits'),
  );

  @override
  Future<int> createAccount({
    required String name,
    required AccountType type,
    required String currency,
    required int initialBalanceMinor,
    int? iconCodePoint,
    int? colorValue,
    String? lastDigits,
  }) {
    return _db
        .into(_db.accounts)
        .insert(
          AccountsCompanion.insert(
            name: name,
            type: type,
            currency: Value<String>(currency),
            initialBalanceMinor: Value<int>(initialBalanceMinor),
            iconCodePoint: Value<int?>(iconCodePoint),
            colorValue: Value<int?>(colorValue),
            lastDigits: Value<String?>(lastDigits),
          ),
        );
  }

  @override
  Future<void> updateAccount(Account account) async {
    await (_db.update(
      _db.accounts,
    )..where(($AccountsTable t) => t.id.equals(account.id))).write(
      AccountsCompanion(
        name: Value<String>(account.name),
        type: Value<AccountType>(account.type),
        currency: Value<String>(account.currency),
        initialBalanceMinor: Value<int>(account.initialBalanceMinor),
        iconCodePoint: Value<int?>(account.iconCodePoint),
        colorValue: Value<int?>(account.colorValue),
        sortOrder: Value<int>(account.sortOrder),
        lastDigits: Value<String?>(account.lastDigits),
      ),
    );
  }

  @override
  Future<void> archiveAccount(int id) => _setArchived(id, archived: true);

  @override
  Future<void> restoreAccount(int id) => _setArchived(id, archived: false);

  @override
  Future<AccountUsage> accountUsage(int id) => accountUsageOf(_db, id);

  @override
  Future<void> deleteAccount(int id, {required int heirId}) =>
      deleteAccountOf(_db, id, heirId: heirId);

  Future<void> _setArchived(int id, {required bool archived}) async {
    await (_db.update(_db.accounts)
          ..where(($AccountsTable t) => t.id.equals(id)))
        .write(AccountsCompanion(isArchived: Value<bool>(archived)));
  }
}
