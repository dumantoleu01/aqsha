import 'dart:async';
import 'dart:ui';

import 'package:injectable/injectable.dart';

import '../../../l10n/app_localizations.dart';
import '../domain/payment_mark.dart';
import '../domain/payment_timeline.dart';
import '../domain/payments_repository.dart';
import '../domain/recurring_payment.dart';
import '../domain/reminder_plan.dart';
import '../domain/reminder_scheduler.dart';

/// Держит напоминания о платежах в актуальном виде: при запуске, при любом
/// изменении платежей и отметок (оплата, правка, архив) и при смене языка
/// заново планирует пуши на 60 дней вперёд.
@lazySingleton
class PaymentRemindersSync {
  PaymentRemindersSync(
    this._payments,
    this._scheduler, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final PaymentsRepository _payments;
  final ReminderScheduler _scheduler;
  final DateTime Function() _clock;

  final List<StreamSubscription<Object?>> _subs =
      <StreamSubscription<Object?>>[];
  List<RecurringPayment>? _list;
  List<PaymentMark>? _marks;
  String _language = 'ru';
  bool _running = false;
  bool _dirty = false;

  /// Начать следить (повторный вызов — мимо).
  void start() {
    if (_subs.isNotEmpty) return;
    _subs
      ..add(
        _payments.watchPayments().listen((List<RecurringPayment> p) {
          _list = p;
          _reschedule();
        }),
      )
      ..add(
        _payments.watchMarks().listen((List<PaymentMark> m) {
          _marks = m;
          _reschedule();
        }),
      );
  }

  /// Язык текстов пушей (`kk` / `ru`).
  void setLanguage(String code) {
    if (code == _language) return;
    _language = code;
    _reschedule();
  }

  Future<void> stop() async {
    await Future.wait(_subs.map((StreamSubscription<Object?> s) => s.cancel()));
    _subs.clear();
  }

  /// Одно перепланирование за раз; изменения во время него — ещё один
  /// проход после.
  Future<void> _reschedule() async {
    if (_list == null || _marks == null) return;
    if (_running) {
      _dirty = true;
      return;
    }
    _running = true;
    do {
      _dirty = false;
      await _scheduler.replaceAll(_notifications());
    } while (_dirty);
    _running = false;
  }

  List<ReminderNotification> _notifications() {
    final List<PaymentMark> marks = _marks!;
    final List<PlannedReminder> plan = planReminders(
      timelines: <PaymentTimeline>[
        for (final RecurringPayment p in _list!)
          PaymentTimeline(
            payment: p,
            marks: <PaymentMark>[
              for (final PaymentMark m in marks)
                if (m.paymentId == p.id) m,
            ],
          ),
      ],
      now: _clock(),
    );
    final AppLocalizations l = lookupAppLocalizations(Locale(_language));
    return <ReminderNotification>[
      for (final (int i, PlannedReminder r) in plan.indexed)
        ReminderNotification(
          id: i + 1,
          fireAt: r.fireAt,
          title: reminderTitle(l, r),
          body: l.payRemindBody,
        ),
    ];
  }
}

/// «Завтра: Kaspi рассрочка iPhone 15 — 25 000 ₸».
String reminderTitle(AppLocalizations l, PlannedReminder r) {
  final String name = r.payment.name;
  final String amount = r.payment.amount.format();
  return switch (r.daysBefore) {
    0 => l.payRemindToday(name, amount),
    1 => l.payRemindTomorrow(name, amount),
    final int days => l.payRemindInDays(days, name, amount),
  };
}
