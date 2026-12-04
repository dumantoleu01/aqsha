import '../../l10n/app_localizations.dart';
import '../money/compact_amount.dart';

/// Сумма [minor] кратко с подписью разряда языка: «2,9к», «13 мың»,
/// «1,2 млн», «850 ₸».
String compactMoneyLabel(AppLocalizations l, int minor) {
  final CompactAmount a = compactAmount(minor);
  return switch (a.scale) {
    CompactScale.none => '${a.digits} ₸',
    CompactScale.thousands => l.amountThousands(a.digits),
    CompactScale.millions => l.amountMillions(a.digits),
  };
}
