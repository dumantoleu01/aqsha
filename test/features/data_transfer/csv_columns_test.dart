import 'package:aqsha/features/data_transfer/domain/csv_columns.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const List<String> aqshaRu = <String>[
    'Дата',
    'Время',
    'Тип',
    'Сумма',
    'Валюта',
    'Счёт',
    'Счёт получателя',
    'Категория',
    'Заметка',
    'Место',
    'Источник',
  ];
  const List<CsvField> aqshaFields = <CsvField>[
    CsvField.date,
    CsvField.time,
    CsvField.type,
    CsvField.amount,
    CsvField.skip,
    CsvField.account,
    CsvField.transferAccount,
    CsvField.category,
    CsvField.note,
    CsvField.merchant,
    CsvField.skip,
  ];

  test('свой экспорт Aqsha узнаётся по заголовкам и сопоставляется весь', () {
    final CsvColumnGuess guess = guessCsvColumns(
      <String>[...aqshaRu.map((String h) => ' ${h.toUpperCase()} ')],
      aqshaHeaders: const <List<String>>[aqshaRu],
    );
    expect(guess.preset, CsvPreset.aqsha);
    expect(guess.fields, aqshaFields);
  });

  test(
    'Monefy: дублирующиеся currency и converted amount — не импортировать',
    () {
      final CsvColumnGuess guess = guessCsvColumns(const <String>[
        'date',
        'account',
        'category',
        'amount',
        'currency',
        'converted amount',
        'currency',
        'description',
      ]);
      expect(guess.preset, CsvPreset.monefy);
      expect(guess.fields, const <CsvField>[
        CsvField.date,
        CsvField.account,
        CsvField.category,
        CsvField.amount,
        CsvField.skip,
        CsvField.skip,
        CsvField.skip,
        CsvField.note,
      ]);
    },
  );

  test('общий случай: ключевые слова ru, kk и en', () {
    expect(
      guessCsvColumns(const <String>[
        'Дата операции',
        'Сумма в тенге',
        'Описание',
        'Категория',
        'Курс',
      ]).fields,
      const <CsvField>[
        CsvField.date,
        CsvField.amount,
        CsvField.note,
        CsvField.category,
        CsvField.skip,
      ],
    );
    expect(
      guessCsvColumns(const <String>['Күні', 'Сомасы', 'Санат', 'Шот']).fields,
      const <CsvField>[
        CsvField.date,
        CsvField.amount,
        CsvField.category,
        CsvField.account,
      ],
    );
    final CsvColumnGuess en = guessCsvColumns(const <String>[
      'Date',
      'Amount',
      'Comment',
      'Account',
      'Type',
      'Payee',
    ]);
    expect(en.preset, CsvPreset.generic);
    expect(en.fields, const <CsvField>[
      CsvField.date,
      CsvField.amount,
      CsvField.note,
      CsvField.account,
      CsvField.type,
      CsvField.merchant,
    ]);
  });

  test('второе такое же поле не перехватывает первое', () {
    expect(
      guessCsvColumns(const <String>['Сумма', 'Сумма в валюте']).fields,
      const <CsvField>[CsvField.amount, CsvField.skip],
    );
  });

  test('обязательны дата и сумма', () {
    expect(hasRequiredCsvFields(aqshaFields), isTrue);
    expect(
      hasRequiredCsvFields(const <CsvField>[CsvField.date, CsvField.note]),
      isFalse,
    );
  });
}
