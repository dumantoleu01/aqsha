import '../../import/domain/parsed_entry.dart';
import 'amount_keyword_push_parser.dart';
import 'push_amount_finder.dart';

/// Парсер пуш-уведомлений Halyk (Android: `kz.kkb.homebank`, iPhone: «Halyk»).
///
/// Пуш Halyk: `09:39 Оплата *3235 12 934 ₸ MAINSHOP-09. <реклама Halyk+>`.
/// Описанием берётся место или человек после суммы (`MAINSHOP-09`,
/// `Елена А.`), а если после суммы только карта или остаток — операция
/// до суммы (`Пополнение в терминале`). Реклама и остаток в описание не идут.
/// В DI попадает через `CaptureModule.bankPushParsers`.
class HalykPushParser extends AmountKeywordPushParser {
  const HalykPushParser();

  static final RegExp _time = RegExp(r'^\s*\d{1,2}:\d{2}\s*');
  static final RegExp _card = RegExp(r'\*+\d{4}');
  static final RegExp _sentenceEnd = RegExp(r'\.\s');
  static final RegExp _leadingNoise = RegExp(r'^[\s.,:;]*(?:\*+\d{4}[\s.,]*)?');
  static final RegExp _notAPlace = RegExp(
    r'^(?:доступн|остат|погашен|с карты|по карте|карта|dostupn|ostat|'
    r'available|s karty|po karte)',
    caseSensitive: false,
    unicode: true,
  );

  @override
  String get bankName => 'Halyk';

  @override
  bool supports(String appOrPackage) {
    final String app = appOrPackage.toLowerCase();
    return app.contains('halyk') || app.contains('homebank');
  }

  @override
  ParsedEntry? parse({
    required String title,
    required String content,
    required DateTime timestamp,
  }) {
    final ParsedEntry? entry = super.parse(
      title: title,
      content: content,
      timestamp: timestamp,
    );
    if (entry == null) return null;
    final String? place = describe('$title $content');
    return place == null ? entry : entry.copyWith(description: place);
  }

  /// Место, человек или операция; `null` — оставить текст пуша.
  static String? describe(String text) {
    final PushAmount? amount = PushAmountFinder.first(text);
    if (amount == null) return null;
    final String after = _firstSentence(text.substring(amount.end));
    if (after.isNotEmpty && !_notAPlace.hasMatch(after)) return _person(after);
    final String before = text
        .substring(0, amount.start)
        .replaceFirst(_time, '')
        .replaceAll(_card, '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll(RegExp(r'[\s:,]+$'), '')
        .trim();
    return before.isEmpty ? null : before;
  }

  static String _firstSentence(String tail) {
    final String s = tail.replaceFirst(_leadingNoise, '');
    final int end = s.indexOf(_sentenceEnd);
    final String sentence = end < 0 ? s : s.substring(0, end);
    return sentence.replaceAll(RegExp(r'\.+$'), '').trim();
  }

  /// «Даниял К..: Аренда» → «Даниял К.»: имя без комментария перевода.
  static String _person(String s) {
    final int colon = s.indexOf(':');
    final String name = colon < 0 ? s : s.substring(0, colon);
    return name.replaceAll(RegExp(r'\.{2,}$'), '.').trim();
  }
}
