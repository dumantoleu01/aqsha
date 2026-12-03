/// Ключ продавца — одинаковый в Dart и Swift (см. `docs/ios-autocapture.md`, §3).
///
/// Нижний регистр → всё, что не буква и не цифра, заменить пробелом →
/// схлопнуть пробелы → trim.
abstract final class MerchantKey {
  static final RegExp _notLetterOrDigit = RegExp(
    r'[^\p{L}\p{N}]+',
    unicode: true,
  );

  static String normalize(String raw) =>
      raw.toLowerCase().replaceAll(_notLetterOrDigit, ' ').trim();
}
