import 'package:drift/drift.dart';

import '../../../core/enums.dart';
import '../domain/category.dart';
import '../domain/category_matcher.dart';

/// Один раз, при обновлении базы до 8: у операций из выписок без категории
/// (доходы и расходы) — категория по «Моим местам» и словарю, как при
/// импорте. Выбранные категории, операции не из выписок и переводы не
/// трогаются. Сырой SQL: миграция не зависит от сгенерированных классов.
Future<void> fillImportedCategories(DatabaseConnectionUser db) async {
  final List<Category> categories = <Category>[
    for (final QueryRow r
        in await db
            .customSelect(
              'SELECT id, name_kk, name_ru, type, is_archived FROM categories',
            )
            .get())
      Category(
        id: r.read<int>('id'),
        nameKk: r.read<String>('name_kk'),
        nameRu: r.read<String>('name_ru'),
        type: EntryType.values[r.read<int>('type')],
        isArchived: r.read<bool>('is_archived'),
      ),
  ];
  final Map<String, int> places = <String, int>{
    for (final QueryRow r
        in await db
            .customSelect('SELECT key, category_id FROM merchant_rules')
            .get())
      r.read<String>('key'): r.read<int>('category_id'),
  };
  final List<QueryRow> rows = await db
      .customSelect(
        'SELECT id, type, note FROM transactions WHERE category_id IS NULL '
        'AND note IS NOT NULL AND source = ? AND type IN (?, ?)',
        variables: <Variable<Object>>[
          Variable.withInt(TransactionSource.import.index),
          Variable.withInt(EntryType.income.index),
          Variable.withInt(EntryType.expense.index),
        ],
      )
      .get();
  for (final QueryRow r in rows) {
    final int? id = suggestCategoryId(
      r.read<String>('note'),
      EntryType.values[r.read<int>('type')],
      categories,
      places: places,
    );
    if (id == null) continue;
    await db.customUpdate(
      'UPDATE transactions SET category_id = ? WHERE id = ?',
      variables: <Variable<Object>>[
        Variable.withInt(id),
        Variable.withInt(r.read<int>('id')),
      ],
    );
  }
}
