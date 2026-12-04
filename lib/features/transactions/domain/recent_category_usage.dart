import '../../../core/enums.dart';
import '../../categories/domain/category_usage.dart';
import 'transactions_repository.dart';

/// Как часто выбирали каждую категорию (расходы и доходы) в подтверждённых
/// операциях за [categoryUsageWindow] до [now]: id → число операций.
Future<Map<int, int>> recentCategoryUsage(
  TransactionsRepository transactions, {
  required DateTime now,
}) async {
  final DateTime since = now.subtract(categoryUsageWindow);
  return <int, int>{
    for (final EntryType type in <EntryType>[
      EntryType.expense,
      EntryType.income,
    ])
      ...await transactions.countConfirmedByCategory(since: since, type: type),
  };
}
