import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../payments/domain/payment_mark.dart';
import '../../../payments/domain/payment_timeline.dart';
import '../../../payments/domain/payments_overview.dart';
import '../../../payments/domain/payments_repository.dart';
import '../../../payments/domain/recurring_payment.dart';
import '../../domain/month_calendar.dart';
import '../../domain/transaction_list_item.dart';
import '../../domain/transactions_repository.dart';
import 'month_calendar_state.dart';

/// Календарь месяца: расход и доход по дням, итоги месяца и точки в
/// днях обязательных платежей. Месяц листается; будущие месяцы недоступны.
@injectable
class MonthCalendarCubit extends Cubit<MonthCalendarState> {
  MonthCalendarCubit(
    this._repo,
    PaymentsRepository payments, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(
         MonthCalendarState.loading(
           CalendarMonth.of((clock ?? DateTime.now)()),
         ),
       ) {
    _paymentSubs.addAll(<StreamSubscription<Object?>>[
      payments.watchPayments().listen((List<RecurringPayment> p) {
        _payments = p;
        _publish();
      }),
      payments.watchMarks().listen((List<PaymentMark> m) {
        _marks = m;
        _publish();
      }),
    ]);
  }

  final TransactionsRepository _repo;
  final DateTime Function() _clock;
  StreamSubscription<List<TransactionListItem>>? _sub;
  final List<StreamSubscription<Object?>> _paymentSubs =
      <StreamSubscription<Object?>>[];
  List<RecurringPayment>? _payments;
  List<PaymentMark>? _marks;
  List<TransactionListItem>? _items;

  CalendarMonth get currentMonth => CalendarMonth.of(_clock());

  /// Счета, по которым календарь; пусто — все.
  Set<int> _accountIds = const <int>{};

  /// Первый показ: месяц [month] по счетам [accountIds] (обычно — как в
  /// «Операциях»).
  void open(CalendarMonth month, {Set<int> accountIds = const <int>{}}) {
    _accountIds = accountIds;
    _load(month);
  }

  /// Счета календаря — для записей дня.
  Set<int> get accountIds => _accountIds;

  /// Другой месяц; будущий и тот же — мимо.
  void showMonth(CalendarMonth month) {
    if (month == state.month || month.isAfter(currentMonth)) return;
    _load(month);
  }

  void _load(CalendarMonth month) {
    if (isClosed) return;
    emit(MonthCalendarState.loading(month));
    _items = null;
    _sub?.cancel();
    _sub = _repo
        .watchTransactionsBetween(
          month.start,
          month.end,
          accountIds: _accountIds,
        )
        .listen((List<TransactionListItem> items) {
          if (isClosed || state.month != month) return;
          _items = items;
          _publish();
        });
  }

  void _publish() {
    final List<TransactionListItem>? items = _items;
    final List<RecurringPayment>? payments = _payments;
    final List<PaymentMark>? marks = _marks;
    if (isClosed || items == null || payments == null || marks == null) return;
    final CalendarMonth month = state.month;
    emit(
      MonthCalendarState.loaded(
        MonthCalendar.build(
          month: month,
          items: items,
          today: _clock(),
          plannedDays: plannedDays(PaymentTimeline.all(payments, marks), month),
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    // Все подписки — сразу: при отмене по очереди остальные запросы drift
    // живут, пока не завершится отмена первой.
    await Future.wait(<Future<void>>[
      ?_sub?.cancel(),
      for (final StreamSubscription<Object?> s in _paymentSubs) s.cancel(),
    ]);
    return super.close();
  }
}
