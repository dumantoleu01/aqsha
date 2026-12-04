import '../../../core/enums.dart';
import '../../transactions/domain/transaction_list_item.dart';

/// День зарплаты по доходам [incomes] за последние 3 месяца до [today]: в
/// каждом месяце берётся день самого крупного дохода, из них — самый
/// частый; поровну — день самого позднего месяца. Доходов нет — 1-е число.
int guessPayday(List<TransactionListItem> incomes, {required DateTime today}) {
  final DateTime since = DateTime(today.year, today.month - 3, today.day);
  final Map<int, TransactionListItem> largestByMonth =
      <int, TransactionListItem>{};
  for (final TransactionListItem i in incomes) {
    if (i.type != EntryType.income || i.date.isBefore(since)) continue;
    if (i.date.isAfter(today)) continue;
    final int key = i.date.year * 12 + i.date.month;
    final TransactionListItem? top = largestByMonth[key];
    if (top == null || i.amountMinor > top.amountMinor) largestByMonth[key] = i;
  }
  if (largestByMonth.isEmpty) return 1;
  // Месяцы от позднего к раннему: при равенстве побеждает первый.
  final List<int> days = <int>[
    for (final int key in largestByMonth.keys.toList()..sort((a, b) => b - a))
      largestByMonth[key]!.date.day,
  ];
  final Map<int, int> counts = <int, int>{};
  for (final int d in days) {
    counts[d] = (counts[d] ?? 0) + 1;
  }
  return days.reduce(
    (int best, int d) => counts[d]! > counts[best]! ? d : best,
  );
}

/// Ближайшая зарплата строго после [today]: [day]-е число этого или
/// следующего месяца (31-е в коротком месяце — последний день).
DateTime nextPayday(int day, DateTime today) {
  DateTime inMonth(int month) {
    final int last = DateTime(today.year, month + 1, 0).day;
    return DateTime(today.year, month, day > last ? last : day);
  }

  final DateTime date = DateTime(today.year, today.month, today.day);
  final DateTime current = inMonth(today.month);
  return current.isAfter(date) ? current : inMonth(today.month + 1);
}
