/// Куда идёт колонка CSV при импорте: поле операции Aqsha или никуда.
/// Порядок — порядок в выпадающем списке «Поле Aqsha».
enum CsvField {
  date,
  time,
  amount,
  type,
  category,
  account,
  transferAccount,
  note,
  merchant,
  skip,
}

/// Откуда файл: свой экспорт Aqsha, Monefy или любой другой CSV.
enum CsvPreset { aqsha, monefy, generic }

/// Колонки экспорта Aqsha по порядку; заголовки — на языке интерфейса.
enum AqshaCsvColumn {
  date(CsvField.date),
  time(CsvField.time),
  type(CsvField.type),
  amount(CsvField.amount),
  currency(CsvField.skip),
  account(CsvField.account),
  transferAccount(CsvField.transferAccount),
  category(CsvField.category),
  note(CsvField.note),
  merchant(CsvField.merchant),
  source(CsvField.skip);

  const AqshaCsvColumn(this.field);

  /// Во что колонка импортируется обратно.
  final CsvField field;
}

/// Узнанный файл и поле для каждой колонки.
class CsvColumnGuess {
  const CsvColumnGuess(this.preset, this.fields);

  final CsvPreset preset;
  final List<CsvField> fields;
}

/// Узнаёт файл по заголовкам [headers] и подбирает поле каждой колонке:
/// свой экспорт (заголовки — одни из [aqshaHeaders], ru или kk) — целиком,
/// Monefy — по его именам колонок, иначе — по ключевым словам ru/kk/en.
/// Каждое поле достаётся только первой подходящей колонке.
CsvColumnGuess guessCsvColumns(
  List<String> headers, {
  List<List<String>> aqshaHeaders = const <List<String>>[],
}) {
  final List<String> names = headers.map(_normalize).toList();
  for (final List<String> own in aqshaHeaders) {
    if (_sameNames(names, own.map(_normalize).toList())) {
      return CsvColumnGuess(CsvPreset.aqsha, <CsvField>[
        for (final AqshaCsvColumn c in AqshaCsvColumn.values) c.field,
      ]);
    }
  }
  if (_monefyNames.every(names.contains)) {
    return CsvColumnGuess(
      CsvPreset.monefy,
      _unique(names.map((String n) => _monefyFields[n] ?? CsvField.skip)),
    );
  }
  return CsvColumnGuess(CsvPreset.generic, _unique(names.map(_byKeywords)));
}

/// Без даты и суммы операцию не собрать.
bool hasRequiredCsvFields(List<CsvField> fields) =>
    fields.contains(CsvField.date) && fields.contains(CsvField.amount);

String _normalize(String header) =>
    header.trim().toLowerCase().replaceAll('ё', 'е');

bool _sameNames(List<String> a, List<String> b) {
  if (a.length != b.length) return false;
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// Повтор поля — «не импортировать».
List<CsvField> _unique(Iterable<CsvField> fields) {
  final Set<CsvField> taken = <CsvField>{};
  return <CsvField>[
    for (final CsvField f in fields)
      f == CsvField.skip || taken.add(f) ? f : CsvField.skip,
  ];
}

CsvField _byKeywords(String header) {
  for (final (CsvField field, List<String> words) in _keywords) {
    if (words.any(header.contains)) return field;
  }
  return CsvField.skip;
}

const List<String> _monefyNames = <String>[
  'date',
  'account',
  'category',
  'amount',
  'currency',
  'description',
];

const Map<String, CsvField> _monefyFields = <String, CsvField>{
  'date': CsvField.date,
  'account': CsvField.account,
  'category': CsvField.category,
  'amount': CsvField.amount,
  'description': CsvField.note,
};

/// Ключевые слова заголовков; порядок важен: «Счёт получателя» — раньше
/// «Счёта», «Дата и время» — дата.
const List<(CsvField, List<String>)> _keywords = <(CsvField, List<String>)>[
  (CsvField.transferAccount, <String>['получател', 'алушы', 'to account']),
  (CsvField.date, <String>['дата', 'date', 'күн']),
  (CsvField.time, <String>['время', 'уақыт', 'time']),
  (CsvField.amount, <String>['сумма', 'сома', 'amount', 'sum']),
  (CsvField.type, <String>['тип', 'түр', 'type']),
  (CsvField.category, <String>['категор', 'санат', 'category']),
  (CsvField.account, <String>['счет', 'шот', 'account', 'карта', 'card']),
  (
    CsvField.note,
    <String>[
      'заметк',
      'описан',
      'коммент',
      'назначен',
      'ескертпе',
      'сипаттам',
      'түсінік',
      'description',
      'comment',
      'note',
      'memo',
    ],
  ),
  (CsvField.merchant, <String>['место', 'орн', 'орын', 'merchant', 'payee']),
];
