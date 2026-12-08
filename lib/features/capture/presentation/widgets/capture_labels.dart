import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/payment_origin.dart';

/// Подпись бейджа источника; `null` — бейдж не нужен.
String? paymentOriginLabel(AppLocalizations l, PaymentOrigin origin) =>
    switch (origin) {
      PaymentOrigin.applePay => l.npOriginApplePay,
      PaymentOrigin.kaspiPush => l.npOriginKaspiPush,
      PaymentOrigin.freedomPush => l.npOriginFreedomPush,
      PaymentOrigin.halykPush => l.npOriginHalykPush,
      PaymentOrigin.push => l.npOriginPush,
      PaymentOrigin.none => null,
    };

/// «только что» / «5 мин назад» / «2 ч назад» / «3 дн. назад».
String formatAgo(AppLocalizations l, Duration ago) {
  if (ago.inMinutes < 1) return l.agoJustNow;
  if (ago.inHours < 1) return l.agoMinutes(ago.inMinutes);
  if (ago.inDays < 1) return l.agoHours(ago.inHours);
  return l.agoDays(ago.inDays);
}

/// Время оплаты: сегодня — «09:12», иначе — «2 дек., 09:12».
String formatPaymentTime(BuildContext context, DateTime at, {DateTime? now}) {
  final String locale = Localizations.localeOf(context).toLanguageTag();
  final DateTime today = DateUtils.dateOnly(now ?? DateTime.now());
  final DateFormat format = DateUtils.dateOnly(at) == today
      ? DateFormat.Hm(locale)
      : DateFormat.MMMd(locale).add_Hm();
  return format.format(at);
}
