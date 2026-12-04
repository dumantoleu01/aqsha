import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'due_status.dart';
import 'payment_due.dart';
import 'payment_timeline.dart';
import 'recurring_payment.dart';

part 'payment_match.freezed.dart';

/// «Это она?»: уже записанная трата [transaction], похожая на платёж [due].
@freezed
abstract class PaymentMatch with _$PaymentMatch {
  const factory PaymentMatch({
    required PaymentDue due,
    required TransactionListItem transaction,
  }) = _PaymentMatch;
}

/// Допуск по сумме — 2 %, по дате — 3 дня от даты платежа.
const int matchAmountPercent = 2;
const int matchWindowDays = 3;

/// Похожие траты для текущих неоплаченных платежей: id платежа →
/// совпадение. Трата подходит, если это расход того же счёта или той же
/// категории, сумма отличается не больше чем на 2 %, дата — не дальше 3
/// дней от даты платежа и трата ещё не связана ни с одним платежом
/// ([linkedTransactionIds]). Лучше та же категория, потом ближе по сумме,
/// потом по дате; одна трата — одному платежу (раньше по дате — первым).
/// Ничего не отмечает — только предлагает.
Map<int, PaymentMatch> findPaymentMatches({
  required List<PaymentTimeline> timelines,
  required List<TransactionListItem> expenses,
  required Set<int> linkedTransactionIds,
  required DateTime today,
}) {
  final List<(RecurringPayment, PaymentDue)> open =
      <(RecurringPayment, PaymentDue)>[
        for (final PaymentTimeline t in timelines)
          if (t.currentDue(today) case final PaymentDue due when !due.isPaid)
            (t.payment, due),
      ]..sort((a, b) => a.$2.date.compareTo(b.$2.date));
  final Set<int> used = <int>{...linkedTransactionIds};
  final Map<int, PaymentMatch> matches = <int, PaymentMatch>{};
  for (final (RecurringPayment payment, PaymentDue due) in open) {
    final TransactionListItem? best = _best(payment, due, expenses, used);
    if (best == null) continue;
    used.add(best.id);
    matches[payment.id] = PaymentMatch(due: due, transaction: best);
  }
  return matches;
}

TransactionListItem? _best(
  RecurringPayment payment,
  PaymentDue due,
  List<TransactionListItem> expenses,
  Set<int> used,
) {
  TransactionListItem? best;
  List<int>? bestScore;
  for (final TransactionListItem t in expenses) {
    if (used.contains(t.id) || !_fits(payment, due, t)) continue;
    // Своя категория, потом ближе по сумме, потом по дате.
    final List<int> score = <int>[
      payment.categoryId != null && t.categoryId == payment.categoryId ? 0 : 1,
      (t.amountMinor - payment.amountMinor).abs(),
      daysBetween(due.date, t.date).abs(),
    ];
    if (bestScore == null || _less(score, bestScore)) {
      best = t;
      bestScore = score;
    }
  }
  return best;
}

/// Лексикографически меньше.
bool _less(List<int> a, List<int> b) {
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return a[i] < b[i];
  }
  return false;
}

bool _fits(RecurringPayment payment, PaymentDue due, TransactionListItem t) {
  if (t.type != EntryType.expense) return false;
  final bool sameCategory =
      payment.categoryId != null && t.categoryId == payment.categoryId;
  if (t.accountId != payment.accountId && !sameCategory) return false;
  final int diff = (t.amountMinor - payment.amountMinor).abs();
  if (diff * 100 > payment.amountMinor * matchAmountPercent) return false;
  return daysBetween(due.date, t.date).abs() <= matchWindowDays;
}
