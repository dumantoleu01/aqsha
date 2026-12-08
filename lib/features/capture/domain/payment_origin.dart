import '../../../core/enums.dart';

/// Откуда пришла автозапись — для бейджа в «Новых оплатах».
enum PaymentOrigin {
  applePay,
  kaspiPush,
  freedomPush,
  halykPush,

  /// Пуш банка, который не удалось определить.
  push,

  /// Не автозапись (ручная, импорт) — бейдж не нужен.
  none;

  /// Банк пуша ищется в продавце и заметке, затем в имени счёта
  /// (счёт выбирается по приложению банка, см. `CaptureAccountResolver`).
  static PaymentOrigin of({
    required TransactionSource source,
    String? merchant,
    String? note,
    String? accountName,
  }) => switch (source) {
    TransactionSource.walletPay => applePay,
    TransactionSource.autoPush =>
      _bankIn(<String?>[merchant, note]) ??
          _bankIn(<String?>[accountName]) ??
          push,
    TransactionSource.manual || TransactionSource.import => none,
  };

  static const Map<PaymentOrigin, List<String>> _bankWords =
      <PaymentOrigin, List<String>>{
        kaspiPush: <String>['kaspi', 'каспи'],
        freedomPush: <String>['freedom', 'фридом'],
        halykPush: <String>['halyk', 'халык', 'халық', 'homebank'],
      };

  static PaymentOrigin? _bankIn(List<String?> texts) {
    final String text = texts.whereType<String>().join(' ').toLowerCase();
    if (text.isEmpty) return null;
    for (final MapEntry<PaymentOrigin, List<String>> bank
        in _bankWords.entries) {
      if (bank.value.any(text.contains)) return bank.key;
    }
    return null;
  }
}
