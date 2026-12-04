import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/due_payment.dart';
import '../../domain/payment_mark.dart';
import '../../domain/payment_timeline.dart';
import '../../domain/payments_overview.dart';
import '../../domain/payments_repository.dart';
import '../../domain/recurring_payment.dart';

/// Шторка дня в календаре: платежи по графику в этот день и «Оплатить».
@injectable
class DayPaymentsCubit extends Cubit<List<DuePayment>> {
  DayPaymentsCubit(this._payments, {@ignoreParam DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(const <DuePayment>[]);

  final PaymentsRepository _payments;
  final DateTime Function() _clock;
  final List<StreamSubscription<Object?>> _subs =
      <StreamSubscription<Object?>>[];
  List<RecurringPayment>? _list;
  List<PaymentMark>? _marks;
  DateTime? _day;

  /// День [day] (время не важно).
  void open(DateTime day) {
    _day = day;
    _subs.addAll(<StreamSubscription<Object?>>[
      _payments.watchPayments().listen((List<RecurringPayment> p) {
        _list = p;
        _publish();
      }),
      _payments.watchMarks().listen((List<PaymentMark> m) {
        _marks = m;
        _publish();
      }),
    ]);
  }

  /// «Оплатить»: операция сегодняшним числом и отметка.
  Future<PaymentMark> pay(DuePayment item) =>
      _payments.pay(item.payment, item.due, date: _clock());

  /// Отмена «Оплатить»: отметка и её операция.
  Future<void> undo(PaymentMark mark) =>
      _payments.removeMark(mark, deleteTransaction: true);

  void _publish() {
    final List<RecurringPayment>? list = _list;
    final List<PaymentMark>? marks = _marks;
    final DateTime? day = _day;
    if (isClosed || list == null || marks == null || day == null) return;
    emit(duesOn(PaymentTimeline.all(list, marks), day));
  }

  @override
  Future<void> close() async {
    await Future.wait(_subs.map((StreamSubscription<Object?> s) => s.cancel()));
    return super.close();
  }
}
