import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../../transactions/domain/transaction_list_item.dart';
import '../../../transactions/domain/transactions_repository.dart';
import '../../domain/due_payment.dart';
import '../../domain/payment_mark.dart';
import '../../domain/payment_match.dart';
import '../../domain/payments_overview.dart';
import '../../domain/payments_repository.dart';
import '../../domain/recurring_payment.dart';
import 'payments_state.dart';

/// Экран «Платежи»: сводка месяца и группы платежей вживую, «Оплатить»,
/// «Это она» и отмена.
@injectable
class PaymentsCubit extends Cubit<PaymentsState> {
  PaymentsCubit(
    this._payments,
    TransactionsRepository transactions,
    CategoriesRepository categories, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(const PaymentsState.loading()) {
    final DateTime today = _clock();
    _subs.addAll(<StreamSubscription<Object?>>[
      _payments.watchPayments().listen((List<RecurringPayment> p) {
        _active = p;
        _publish();
      }),
      _payments.watchArchivedPayments().listen((List<RecurringPayment> p) {
        _archived = p;
        _publish();
      }),
      _payments.watchMarks().listen((List<PaymentMark> m) {
        _marks = m;
        _publish();
      }),
      // Траты для «Это она?»: окно ±3 дня вокруг текущих платежей.
      transactions
          .watchTransactionsBetween(
            DateTime(today.year, today.month, today.day - 40),
            DateTime(today.year, today.month, today.day + 4),
          )
          .listen((List<TransactionListItem> t) {
            _expenses = t;
            _publish();
          }),
      categories.watchCategories(type: EntryType.expense).listen((
        List<Category> c,
      ) {
        _categories = <int, Category>{for (final Category x in c) x.id: x};
        _publish();
      }),
    ]);
  }

  final PaymentsRepository _payments;
  final DateTime Function() _clock;
  final List<StreamSubscription<Object?>> _subs =
      <StreamSubscription<Object?>>[];

  List<RecurringPayment>? _active;
  List<RecurringPayment>? _archived;
  List<PaymentMark>? _marks;
  List<TransactionListItem>? _expenses;
  Map<int, Category>? _categories;

  void _publish() {
    final List<RecurringPayment>? active = _active;
    final List<RecurringPayment>? archived = _archived;
    final List<PaymentMark>? marks = _marks;
    final List<TransactionListItem>? expenses = _expenses;
    final Map<int, Category>? categories = _categories;
    if (isClosed || active == null || archived == null || marks == null) {
      return;
    }
    if (expenses == null || categories == null) return;
    emit(
      PaymentsState.loaded(
        overview: PaymentsOverview.build(
          today: _clock(),
          payments: active,
          archived: archived,
          marks: marks,
          expenses: expenses,
        ),
        categories: categories,
      ),
    );
  }

  /// «Оплатить»: операция сегодняшним числом и отметка. Отметка — для
  /// «Отменить».
  Future<PaymentMark> pay(DuePayment item) =>
      _payments.pay(item.payment, item.due, date: _clock());

  /// «Это она»: отметить платёж найденной тратой.
  Future<PaymentMark?> confirmMatch(DuePayment item) async {
    final PaymentMatch? match = item.match;
    if (match == null) return null;
    return _payments.link(match.due, match.transaction.id);
  }

  /// Отмена «Оплатить» ([deleteTransaction] — и операции) или «Это она».
  Future<void> undo(PaymentMark mark, {required bool deleteTransaction}) =>
      _payments.removeMark(mark, deleteTransaction: deleteTransaction);

  @override
  Future<void> close() async {
    await Future.wait(_subs.map((StreamSubscription<Object?> s) => s.cancel()));
    return super.close();
  }
}
