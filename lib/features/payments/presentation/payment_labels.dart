import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/enums.dart';
import '../../../core/theme/skin_tokens.dart';
import '../../../core/ui/date_labels.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/due_status.dart';
import '../domain/payment_due.dart';
import '../domain/payment_schedule.dart';
import '../domain/payment_timeline.dart';

String paymentKindLabel(AppLocalizations l, PaymentKind kind) => switch (kind) {
  PaymentKind.installment => l.payKindInstallment,
  PaymentKind.loan => l.payKindLoan,
  PaymentKind.subscription => l.payKindSubscription,
  PaymentKind.utility => l.payKindUtility,
  PaymentKind.other => l.payKindOther,
};

/// Значок вида — у платежа без категории.
IconData paymentKindIcon(PaymentKind kind) => switch (kind) {
  PaymentKind.installment => Icons.shopping_bag_outlined,
  PaymentKind.loan => Icons.account_balance_outlined,
  PaymentKind.subscription => Icons.autorenew_rounded,
  PaymentKind.utility => Icons.home_outlined,
  PaymentKind.other => Icons.event_repeat_rounded,
};

String reminderLabel(AppLocalizations l, PaymentReminder r) => switch (r) {
  PaymentReminder.off => l.payReminderOff,
  PaymentReminder.sameDay => l.payReminderSameDay,
  PaymentReminder.dayBefore => l.payReminderDayBefore,
  PaymentReminder.threeDaysBefore => l.payReminderThreeDays,
};

/// «каждое 20-е», «каждую неделю, понедельник», «каждый год, 5 марта».
String scheduleLabel(AppLocalizations l, PaymentSchedule s, String lang) =>
    switch (s.frequency) {
      PaymentFrequency.monthly => l.payMonthly(s.day),
      PaymentFrequency.weekly => l.payWeekly(weekdayName(s.day, lang)),
      PaymentFrequency.yearly => l.payYearly(
        // 2000 — високосный: 29 февраля существует.
        DateFormat.MMMMd(lang).format(DateTime(2000, s.month, s.day)),
      ),
    };

/// Полное имя дня недели (1 — понедельник), строчными.
String weekdayName(int weekday, String lang) =>
    // 1 января 2001 — понедельник.
    DateFormat.EEEE(lang).format(DateTime(2001, 1, weekday)).toLowerCase();

String dueStatusLabel(AppLocalizations l, DueStatus s) => switch (s) {
  DuePaid() => l.payStatusPaid,
  DueOverdue() => l.payStatusOverdue,
  DueToday() => l.payStatusToday,
  DueInDays(:final int days) => l.payStatusInDays(days),
};

/// Оплачен — цветом дохода, просрочен — ошибки, скоро (до 3 дней) —
/// акцентом, позже — приглушённо.
Color dueStatusColor(SkinTokens skin, DueStatus s) => switch (s) {
  DuePaid() => skin.income,
  DueOverdue() => skin.error,
  DueToday() => skin.accent,
  DueInDays(:final int days) => days <= 3 ? skin.accent : skin.muted,
};

/// Подпись даты платежа: «20 дек.» или «7-й из 12 · 20 дек.».
String dueDateLabel(
  AppLocalizations l,
  PaymentDue due,
  PaymentTimeline t,
  String lang,
) {
  final String date = shortDayMonth(due.date, lang);
  final int? number = due.number;
  final int? total = t.payment.totalCount;
  if (number == null || total == null) return date;
  return '$date · ${l.payNumberOf(number, total)}';
}

/// Дата с годом без «г.»: «12 мая 2027».
String dayMonthYear(DateTime date, String lang) =>
    '${dayAndMonth(date, lang)} ${date.year}';
