/// Символ, которым рисуется личность (лиц не рисуем: у части этих людей нет
/// прижизненных изображений, а привычные портреты — работы художников).
enum PersonSymbol {
  /// Циркуль и чертёж — учёный.
  geometry,

  /// Домбыра — акын, күйші.
  dombra,

  /// Роза ветров — путешественник.
  compass,

  /// Перо — поэт.
  quill,

  /// Туу (знамя) — хан и полководец.
  banner,

  /// Шаңырақ — объединитель.
  shanyrak,
}

/// Личность с банкноты тенге образца 1993 года (серия «Портреты», в
/// обращении с 15 ноября 1993). Номиналы — Tengrinews, 15.11.2023
/// («30-летие тенге»), и Нацбанк РК («История национальной валюты»).
/// Тексты — в arb: `person{order}Name/Years/Role/Fact`.
class BanknotePerson {
  const BanknotePerson(this.order, this.denomination, this.symbol);

  /// Номер по порядку номиналов, 1…7.
  final int order;

  /// Номинал банкноты, тенге.
  final int denomination;

  final PersonSymbol symbol;
}

/// әл-Фараби, Сүйінбай, Құрманғазы, Шоқан Уәлиханов, Абай, Әбілқайыр хан,
/// Абылай хан.
const List<BanknotePerson> banknotePersons = <BanknotePerson>[
  BanknotePerson(1, 1, PersonSymbol.geometry),
  BanknotePerson(2, 3, PersonSymbol.dombra),
  BanknotePerson(3, 5, PersonSymbol.dombra),
  BanknotePerson(4, 10, PersonSymbol.compass),
  BanknotePerson(5, 20, PersonSymbol.quill),
  BanknotePerson(6, 50, PersonSymbol.banner),
  BanknotePerson(7, 100, PersonSymbol.shanyrak),
];

/// Личность дня [date]: по кругу с 10 декабря 2026, так что в День
/// Независимости, 16 декабря, — Абылай хан, объединитель трёх жузов.
BanknotePerson personOfDay(DateTime date) {
  final int days = DateTime.utc(
    date.year,
    date.month,
    date.day,
  ).difference(DateTime.utc(2026, 12, 10)).inDays;
  return banknotePersons[days % banknotePersons.length];
}
