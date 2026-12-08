/// Чистка колонки «Детали» выписки Freedom: подвал страницы, служебные
/// приписки, реквизиты перевода.
abstract final class FreedomDetails {
  /// Подвал каждой страницы и приписка у последних строк таблицы.
  static final List<RegExp> _noise = <RegExp>[
    RegExp(r'\s*Подлинность справки[\s\S]*?check-receipt\S*'),
    RegExp(
      r'\s*Сумма в обработке\.\s*Банк ожидает подтверждения от платежной '
      r'системы\.?',
    ),
  ];

  /// «Назначение: ФИО: Аслан Ж.. Мобильный: …» — перевод по номеру телефона.
  static final RegExp _recipient = RegExp(r'ФИО:\s*(.+?)\s+Мобильный');
  static final RegExp _feeNote = RegExp(
    r'\.?\s*Комиссия:\s*[\d\s.,]*\s*(?:тг|₸)\.?$',
  );
  static final RegExp _giftNote = RegExp(
    r'\s+(?:\.\s+)?Безвозмездный перевод\.?$',
    caseSensitive: false,
  );

  /// Без подвала и приписок — для поиска операции в начале строки.
  static String withoutNoise(String s) {
    String out = s;
    for (final RegExp r in _noise) {
      out = out.replaceAll(r, ' ');
    }
    return out.trim();
  }

  /// Коротко: получатель перевода или текст без служебных хвостов.
  static String shorten(String details) {
    final RegExpMatch? to = _recipient.firstMatch(details);
    final String s = to != null
        ? to.group(1)!
        : details.replaceFirst(_feeNote, '').replaceFirst(_giftNote, '');
    return s
        .replaceFirst(RegExp(r'^[\s.:]+'), '')
        .replaceAll(RegExp(r'\.{2,}'), '.')
        .replaceFirst(RegExp(r'\s+\.$'), '')
        .trim();
  }
}
