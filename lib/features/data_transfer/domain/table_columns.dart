/// Куда идёт колонка CSV при импорте: поле операции Aqsha или никуда.
/// Порядок — порядок в выпадающем списке «Поле Aqsha».
enum TableField {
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
enum TablePreset { aqsha, monefy, generic }

/// Колонки экспорта Aqsha по порядку; заголовки — на языке интерфейса.
enum AqshaColumn {
  date(TableField.date),
  time(TableField.time),
  type(TableField.type),
  amount(TableField.amount),
  currency(TableField.skip),
  account(TableField.account),
  transferAccount(TableField.transferAccount),
  category(TableField.category),
  note(TableField.note),
  merchant(TableField.merchant),
  source(TableField.skip);

  const AqshaColumn(this.field);

  /// Во что колонка импортируется обратно.
  final TableField field;
}

/// Узнанный файл и поле для каждой колонки.
class TableColumnGuess {
  const TableColumnGuess(this.preset, this.fields);

  final TablePreset preset;
  final List<TableField> fields;
}

/// Узнаёт файл по заголовкам [headers] и подбирает поле каждой колонке:
/// свой экспорт (заголовки — одни из [aqshaHeaders], ru или kk) — целиком,
/// Monefy — по его именам колонок, иначе — по ключевым словам ru/kk/en.
/// Каждое поле достаётся только первой подходящей колонке.
TableColumnGuess guessTableColumns(
  List<String> headers, {
  List<List<String>> aqshaHeaders = const <List<String>>[],
}) {
  final List<String> names = headers.map(_normalize).toList();
  for (final List<String> own in aqshaHeaders) {
    if (_sameNames(names, own.map(_normalize).toList())) {
      return TableColumnGuess(TablePreset.aqsha, <TableField>[
        for (final AqshaColumn c in AqshaColumn.values) c.field,
      ]);
    }
  }
  if (_monefyNames.every(names.contains)) {
    return TableColumnGuess(
      TablePreset.monefy,
      _unique(names.map((String n) => _monefyFields[n] ?? TableField.skip)),
    );
  }
  return TableColumnGuess(TablePreset.generic, _unique(names.map(_byKeywords)));
}

/// Без даты и суммы операцию не собрать.
bool hasRequiredTableFields(List<TableField> fields) =>
    fields.contains(TableField.date) && fields.contains(TableField.amount);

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
List<TableField> _unique(Iterable<TableField> fields) {
  final Set<TableField> taken = <TableField>{};
  return <TableField>[
    for (final TableField f in fields)
      f == TableField.skip || taken.add(f) ? f : TableField.skip,
  ];
}

TableField _byKeywords(String header) {
  for (final (TableField field, List<String> words) in _keywords) {
    if (words.any(header.contains)) return field;
  }
  return TableField.skip;
}

const List<String> _monefyNames = <String>[
  'date',
  'account',
  'category',
  'amount',
  'currency',
  'description',
];

const Map<String, TableField> _monefyFields = <String, TableField>{
  'date': TableField.date,
  'account': TableField.account,
  'category': TableField.category,
  'amount': TableField.amount,
  'description': TableField.note,
};

/// Ключевые слова заголовков; порядок важен: «Счёт получателя» — раньше
/// «Счёта», «Дата и время» — дата.
const List<(TableField, List<String>)> _keywords = <(TableField, List<String>)>[
  (TableField.transferAccount, <String>['получател', 'алушы', 'to account']),
  (TableField.date, <String>['дата', 'date', 'күн']),
  (TableField.time, <String>['время', 'уақыт', 'time']),
  (TableField.amount, <String>['сумма', 'сома', 'amount', 'sum']),
  (TableField.type, <String>['тип', 'түр', 'type']),
  (TableField.category, <String>['категор', 'санат', 'category']),
  (TableField.account, <String>['счет', 'шот', 'account', 'карта', 'card']),
  (
    TableField.note,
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
  (TableField.merchant, <String>['место', 'орн', 'орын', 'merchant', 'payee']),
];
