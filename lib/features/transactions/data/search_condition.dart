import 'package:drift/drift.dart';
import 'package:drift/extensions/native.dart';

import '../../../core/database/app_database.dart';
import '../../../core/money/money.dart';
import '../domain/transaction_filter.dart';

/// SQL-условие поиска [filter] по операциям с присоединёнными категориями.
///
/// Текст сравнивается функцией `containsCase` (на Dart, без учёта регистра
/// и для кириллицы — `LIKE` в SQLite так умеет только с латиницей). Текст,
/// который читается как сумма в тенге, ищется ещё и по сумме.
Expression<bool> searchCondition(AppDatabase db, TransactionFilter filter) {
  final $TransactionsTable t = db.transactions;
  final Set<int> accounts = filter.accountIds;
  final DateTime? from = filter.from;
  final DateTime? to = filter.to;
  final List<Expression<bool>> parts = <Expression<bool>>[
    if (filter.query.isNotEmpty) _textMatches(db, filter.query),
    if (accounts.isNotEmpty)
      t.accountId.isIn(accounts) | t.transferAccountId.isIn(accounts),
    if (filter.categoryIds.isNotEmpty) t.categoryId.isIn(filter.categoryIds),
    if (filter.types.isNotEmpty)
      t.type.isIn(filter.types.map((Enum e) => e.index)),
    if (filter.sources.isNotEmpty)
      t.source.isIn(filter.sources.map((Enum e) => e.index)),
    if (from != null) t.date.isBiggerOrEqualValue(from),
    if (to != null) t.date.isSmallerThanValue(to),
  ];
  return parts.isEmpty ? const Constant<bool>(true) : Expression.and(parts);
}

Expression<bool> _textMatches(AppDatabase db, String query) {
  final $TransactionsTable t = db.transactions;
  final $CategoriesTable c = db.categories;
  final int? amount = Money.tryParse(query)?.minorUnits;
  return Expression.or(<Expression<bool>>[
    t.note.containsCase(query),
    t.merchant.containsCase(query),
    c.nameKk.containsCase(query),
    c.nameRu.containsCase(query),
    if (amount != null && amount > 0) t.amountMinor.equals(amount),
  ]);
}
