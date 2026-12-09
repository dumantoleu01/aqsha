import '../../../core/enums.dart';
import '../domain/parsed_entry.dart';
import '../domain/parsed_statement.dart';
import 'freedom_card_head.dart';
import 'freedom_details.dart';
import 'statement_head.dart';

/// Парсер текста PDF-выписки Freedom («Выписка по карте Deposit Card»).
///
/// Строка таблицы (по выпискам 2026, тесты ZenPlugins):
/// `05.04.2026 -7,560.00 ₸ KZT Покупка SMART POINT ALMATY` — дата, сумма со
/// знаком (тысячи через запятую, копейки через точку), символ и код валюты,
/// операция, детали. Берутся только операции в тенге.
///
/// В одном PDF бывает несколько карт: блок каждой начинается словами
/// «Выписка по карте», дальше номер карты, счета с остатками и строки.
class FreedomStatementParser {
  const FreedomStatementParser();

  static final RegExp _marker = RegExp(
    r'Фридом\s+Банк|Freedom\s+Bank|KSNVKZKA',
    caseSensitive: false,
    unicode: true,
  );
  static final RegExp _rowStart = RegExp(
    r'(\d{2})\.(\d{2})\.(\d{4}) ([+\-−]) ?(\d[\d,]*)(?:\.(\d{1,2}))? '
    r'[^\s\d]{1,3} ([A-Z]{3}) ',
  );
  static final RegExp _cardStart = RegExp(r'Выписка по карте');
  static final RegExp _bankHeader = RegExp(r'АО "Фридом Банк Казахстан"');
  static final RegExp _tableHeader = RegExp(
    r'\s*Дата Сумма Валюта Операция Детали\s*',
  );

  /// Операции из колонки «Операция»; длинные — раньше коротких.
  static const List<String> _operations = <String>[
    'Между своими счетами',
    'Сумма в обработке',
    'Вознаграждение',
    'Replenishment',
    'Withdrawals',
    'Пополнение',
    'Толықтыру',
    'Ақша алу',
    'Перевод',
    'Покупка',
    'Платеж',
    'Другое',
    'Снятие',
    'Возврат',
  ];

  /// Где в шапке назван Freedom; `null` — это не выписка Freedom.
  static int? markerAt(String text) => bankMarkerAt(text, _marker);

  static bool recognizes(String text) => markerAt(text) != null;

  /// Строки всех карт подряд.
  List<ParsedEntry> parse(String raw) => <ParsedEntry>[
    for (final StatementCard c in parseCards(raw)) ...c.entries,
  ];

  /// Карты выписки по порядку. Нет слов «Выписка по карте» — одна карта
  /// без цифр.
  List<StatementCard> parseCards(String raw) {
    final String text = raw.replaceAll(RegExp(r'\s+'), ' ');
    final List<int> starts = <int>[
      for (final RegExpMatch m in _cardStart.allMatches(text)) m.start,
    ];
    if (starts.isEmpty) {
      return <StatementCard>[StatementCard(entries: _rows(text))];
    }
    return <StatementCard>[
      for (int i = 0; i < starts.length; i++)
        _card(
          text.substring(
            starts[i],
            i + 1 < starts.length ? _headerStart(text, starts[i + 1]) : null,
          ),
        ),
    ];
  }

  /// Шапка банка («АО "Фридом Банк Казахстан" БИК …») перед «Выписка по
  /// карте» в [cardStart] — где кончается предыдущая карта.
  static int _headerStart(String text, int cardStart) {
    final int bank = text.lastIndexOf(_bankHeader, cardStart);
    return bank >= 0 && cardStart - bank < 400 ? bank : cardStart;
  }

  StatementCard _card(String block) {
    final int firstRow = _rowStart.firstMatch(block)?.start ?? block.length;
    final FreedomCardHead head = FreedomCardHead.parse(
      block.substring(0, firstRow),
    );
    return StatementCard(
      lastDigits: head.lastDigits,
      product: head.product,
      balanceMinor: head.balanceMinor,
      entries: _rows(block),
    );
  }

  /// Строки в тенге из текста одной карты (пробелы уже схлопнуты).
  List<ParsedEntry> _rows(String text) {
    final List<RegExpMatch> rows = _rowStart.allMatches(text).toList();
    final List<ParsedEntry> result = <ParsedEntry>[];
    for (int i = 0; i < rows.length; i++) {
      final RegExpMatch m = rows[i];
      if (m.group(7) != 'KZT') continue;
      final int end = i + 1 < rows.length ? rows[i + 1].start : text.length;
      final int amount = _minor(m.group(5)!, m.group(6));
      if (amount == 0) continue;
      result.add(
        ParsedEntry(
          date: DateTime(
            int.parse(m.group(3)!),
            int.parse(m.group(2)!),
            int.parse(m.group(1)!),
          ),
          amountMinor: amount,
          type: m.group(4) == '+' ? EntryType.income : EntryType.expense,
          description: _describe(text.substring(m.end, end)),
        ),
      );
    }
    return result;
  }

  /// Детали без названия операции; нет деталей — сама операция.
  static String _describe(String tail) {
    final String s = FreedomDetails.withoutNoise(
      tail.replaceAll(_tableHeader, ' '),
    );
    for (final String op in _operations) {
      if (!s.startsWith(op)) continue;
      final String details = _clean(s.substring(op.length));
      return details.isEmpty ? op : details;
    }
    return _clean(s);
  }

  static String _clean(String s) => FreedomDetails.shorten(s)
      // Точка в конце — убрать, но не у инициала: «Аслан Ж.».
      .replaceFirst(RegExp(r'(?<!\s\p{Lu})\.$', unicode: true), '')
      .trim();

  static int _minor(String whole, String? fraction) =>
      int.parse(whole.replaceAll(',', '')) * 100 +
      (fraction == null ? 0 : int.parse(fraction.padRight(2, '0')));
}
