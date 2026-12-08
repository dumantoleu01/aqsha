import '../../../core/enums.dart';

/// Слова, по которым видно, что за операция в пуше банка
/// (русский, казахский, английский и транслит).
///
/// Те же списки — в `PushAmount` (`ios/Runner/Capture/CaptureIntents.swift`).
abstract final class PushOperationWords {
  /// Проверяются раньше расходных: «Вы получили перевод» — доход,
  /// «Отмена покупки» — возврат, «Перевод на карту *3235» (Halyk) — на свою.
  static const List<String> _income = <String>[
    'перевод на карту *',
    'perevod na kartu *',
    'пополн',
    'поступ',
    'зачисл',
    'возврат',
    'отмен',
    'получил',
    'кешбэк',
    'кэшбэк',
    'проценты',
    'вознагражд',
    'толықт',
    'түсті',
    'қайтар',
    'popolnen',
    'vozvrat',
    'zachislen',
    'received',
    'refund',
    'top up',
    'top-up',
  ];

  static const List<String> _expense = <String>[
    'покупк',
    'оплат',
    'списан',
    'снят',
    'перевод',
    'перевел',
    'платеж',
    'платёж',
    'погашение',
    'комисси',
    'чаевые',
    'сатып ал',
    'аударым',
    'төле',
    'ақша ал',
    'oplata',
    'pokupka',
    'perevod',
    'snyatie',
    'spisanie',
    'payment',
    'purchase',
    'withdrawal',
  ];

  /// Пуш с суммой, но без списания: код, напоминание, отказ, бонусы.
  static final RegExp _notAnOperation = RegExp(
    r'никому\s+не|nikomu\s+ne|код\s*:?\s*\d{4}|kod\s*:?\s*\d{4}|parol|'
    r'напоминаем|выставлен\p{L}*\s+сч|оплатите|'
    r'превышен|отклонен|'
    r'(?:получил\p{L}*|получено|начислено)\s*:?\s*[\d\s.,]*бонус',
    caseSensitive: false,
    unicode: true,
  );

  static bool isNotAnOperation(String text) => _notAnOperation.hasMatch(text);

  /// Тип по словам операции; `null` — слов нет.
  static EntryType? typeOf(String text) {
    final String low = text.toLowerCase();
    if (_income.any(low.contains)) return EntryType.income;
    if (_expense.any(low.contains)) return EntryType.expense;
    return null;
  }
}
