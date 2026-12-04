import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/transaction.dart';

/// Строка таблицы операций → доменная [Transaction].
extension TransactionRowToDomain on TransactionRow {
  Transaction toDomain() => Transaction(
    id: id,
    accountId: accountId,
    categoryId: categoryId,
    amountMinor: amountMinor,
    type: type,
    date: date,
    note: note,
    merchant: merchant,
    source: source,
    status: status,
    transferAccountId: transferAccountId,
    importHash: importHash,
    createdAt: createdAt,
  );
}

/// Доменная [Transaction] → строки для записи в БД.
extension TransactionToCompanion on Transaction {
  /// Поля, которые меняет правка. Источник, хэш, статус и дата создания —
  /// не трогаются: правка автозаписи остаётся автозаписью.
  TransactionsCompanion get editableFields => TransactionsCompanion(
    accountId: Value<int>(accountId),
    categoryId: Value<int?>(categoryId),
    amountMinor: Value<int>(amountMinor),
    type: Value<EntryType>(type),
    date: Value<DateTime>(date),
    note: Value<String?>(note),
    merchant: Value<String?>(merchant),
    transferAccountId: Value<int?>(transferAccountId),
  );

  /// Запись целиком, с тем же id — для «Отменить» после удаления.
  TransactionsCompanion get fullRow => editableFields.copyWith(
    id: Value<int>(id),
    source: Value<TransactionSource>(source),
    status: Value<TransactionStatus>(status),
    importHash: Value<String?>(importHash),
    createdAt: createdAt == null
        ? const Value<DateTime>.absent()
        : Value<DateTime>(createdAt!),
  );
}
