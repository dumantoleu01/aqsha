import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';

int _nextId = 1;

/// Запись ленты для тестов отчётов: сумма в тенге, тип, дата и категория.
TransactionListItem entry(
  int tenge,
  DateTime date, {
  EntryType type = EntryType.expense,
  int? category,
  String? name,
}) => TransactionListItem(
  id: _nextId++,
  amountMinor: tenge * 100,
  type: type,
  date: date,
  accountName: 'Kaspi Gold',
  categoryId: category,
  categoryNameRu: name ?? (category == null ? null : 'Категория $category'),
  categoryNameKk: name ?? (category == null ? null : 'Санат $category'),
);

/// Расход [tenge] ₸ категории [category] в дату [date].
TransactionListItem spend(int tenge, DateTime date, {int? category}) =>
    entry(tenge, date, category: category);

/// Доход [tenge] ₸ в дату [date].
TransactionListItem earn(int tenge, DateTime date, {int? category}) =>
    entry(tenge, date, type: EntryType.income, category: category);

/// Перевод между своими счетами — не доход и не расход.
TransactionListItem transfer(int tenge, DateTime date, {int? category}) =>
    entry(tenge, date, type: EntryType.transfer, category: category);
