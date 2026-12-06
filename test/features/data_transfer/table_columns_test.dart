import 'package:aqsha/features/data_transfer/domain/table_columns.dart';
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
  const List<TableField> aqshaFields = <TableField>[
    TableField.date,
    TableField.time,
    TableField.type,
    TableField.amount,
    TableField.skip,
    TableField.account,
    TableField.transferAccount,
    TableField.category,
    TableField.note,
    TableField.merchant,
    TableField.skip,
  ];

  test('свой экспорт Aqsha узнаётся по заголовкам и сопоставляется весь', () {
    final TableColumnGuess guess = guessTableColumns(
      <String>[...aqshaRu.map((String h) => ' ${h.toUpperCase()} ')],
      aqshaHeaders: const <List<String>>[aqshaRu],
    );
    expect(guess.preset, TablePreset.aqsha);
    expect(guess.fields, aqshaFields);
  });

  test(
    'Monefy: дублирующиеся currency и converted amount — не импортировать',
    () {
      final TableColumnGuess guess = guessTableColumns(const <String>[
        'date',
        'account',
        'category',
        'amount',
        'currency',
        'converted amount',
        'currency',
        'description',
      ]);
      expect(guess.preset, TablePreset.monefy);
      expect(guess.fields, const <TableField>[
        TableField.date,
        TableField.account,
        TableField.category,
        TableField.amount,
        TableField.skip,
        TableField.skip,
        TableField.skip,
        TableField.note,
      ]);
    },
  );

  test('общий случай: ключевые слова ru, kk и en', () {
    expect(
      guessTableColumns(const <String>[
        'Дата операции',
        'Сумма в тенге',
        'Описание',
        'Категория',
        'Курс',
      ]).fields,
      const <TableField>[
        TableField.date,
        TableField.amount,
        TableField.note,
        TableField.category,
        TableField.skip,
      ],
    );
    expect(
      guessTableColumns(const <String>[
        'Күні',
        'Сомасы',
        'Санат',
        'Шот',
      ]).fields,
      const <TableField>[
        TableField.date,
        TableField.amount,
        TableField.category,
        TableField.account,
      ],
    );
    final TableColumnGuess en = guessTableColumns(const <String>[
      'Date',
      'Amount',
      'Comment',
      'Account',
      'Type',
      'Payee',
    ]);
    expect(en.preset, TablePreset.generic);
    expect(en.fields, const <TableField>[
      TableField.date,
      TableField.amount,
      TableField.note,
      TableField.account,
      TableField.type,
      TableField.merchant,
    ]);
  });

  test('второе такое же поле не перехватывает первое', () {
    expect(
      guessTableColumns(const <String>['Сумма', 'Сумма в валюте']).fields,
      const <TableField>[TableField.amount, TableField.skip],
    );
  });

  test('обязательны дата и сумма', () {
    expect(hasRequiredTableFields(aqshaFields), isTrue);
    expect(
      hasRequiredTableFields(const <TableField>[
        TableField.date,
        TableField.note,
      ]),
      isFalse,
    );
  });
}
