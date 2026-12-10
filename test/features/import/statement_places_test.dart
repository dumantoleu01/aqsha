import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/import/domain/build_statement_batch.dart';
import 'package:aqsha/features/import/domain/card_target.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:aqsha/features/import/domain/parsed_statement.dart';
import 'package:aqsha/features/import/domain/statement_group.dart';
import 'package:aqsha/features/import/domain/statement_import_store.dart';
import 'package:aqsha/features/import/domain/statement_row.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'statement_test_env.dart';

/// «Мои места» в импорте выписки: место важнее словаря, категория,
/// выбранная в предпросмотре вручную, запоминается при записи.
void main() {
  late StatementTestEnv env;

  setUp(() async => env = await StatementTestEnv.create());
  tearDown(() => env.db.close());

  /// Строка старой фикстуры Freedom (одна карта) по описанию.
  StatementRow row(StatementImportPreview s, String description) => s
      .groups
      .single
      .rows
      .firstWhere((StatementRow r) => r.entry.description == description);

  int index(StatementImportPreview s, String description) =>
      s.groups.single.rows.indexOf(row(s, description));

  Future<Map<String, int>> places() async => <String, int>{
    for (final MerchantRuleRow r
        in await env.db.select(env.db.merchantRules).get())
      r.key: r.categoryId,
  };

  test('место из «Моих мест» важнее словаря', () async {
    final int food = await env.category('Продукты');
    await env.merchantRules.remember(
      key: 'coffee hub astana kz',
      categoryId: food,
    );
    final StatementImportCubit c = env.cubit();
    await c.pick();
    final StatementImportPreview s = c.state as StatementImportPreview;
    expect(row(s, 'COFFEE HUB ASTANA KZ').categoryId, food);
    expect(
      row(s, 'APPLE.COM BILL ITUNES.COM IE').categoryId,
      await env.category('Подписки'),
    );
    await c.close();
  });

  test(
    'ручной выбор запоминается — во второй выписке категория сама',
    () async {
      final int clothes = await env.category('Одежда');
      final StatementImportCubit c = env.cubit();
      await c.pick();
      StatementImportPreview s = c.state as StatementImportPreview;
      expect(row(s, 'IP DINARA TARAZ KZ').categoryId, isNull);
      expect(row(s, 'IP DINARA TARAZ KZ').categoryPicked, isFalse);

      c.setCategory(0, index(s, 'IP DINARA TARAZ KZ'), clothes);
      s = c.state as StatementImportPreview;
      expect(row(s, 'IP DINARA TARAZ KZ').categoryPicked, isTrue);
      await c.importAll();
      await c.close();

      // Подсказки словаря («Кафе» у COFFEE HUB) — не места.
      expect(await places(), <String, int>{'ip dinara taraz kz': clothes});
      final TransactionRow saved = (await env.rows()).firstWhere(
        (TransactionRow t) => t.note == 'IP DINARA TARAZ KZ',
      );
      expect(saved.categoryId, clothes);

      final StatementImportCubit again = env.cubit();
      await again.pick();
      final StatementImportPreview next = again.state as StatementImportPreview;
      expect(row(next, 'IP DINARA TARAZ KZ').categoryId, clothes);
      expect(row(next, 'IP DINARA TARAZ KZ').categoryPicked, isFalse);
      await again.close();
    },
  );

  test('место — только у обычной операции с категорией', () {
    ParsedEntry entry(String d, {EntryType type = EntryType.expense}) =>
        ParsedEntry(
          date: DateTime(2026, 12, 8),
          amountMinor: 100000,
          type: type,
          description: d,
        );
    StatementGroup group(CardTarget target, List<StatementRow> rows) =>
        StatementGroup(
          card: StatementCard(
            entries: <ParsedEntry>[for (final StatementRow r in rows) r.entry],
          ),
          target: target,
          rows: rows,
        );

    final StatementImportBatch batch = buildStatementBatch(<StatementGroup>[
      group(const CardTarget.existing(1), <StatementRow>[
        StatementRow(
          entry: entry('Magnum Cash&Carry'),
          categoryId: 7,
          categoryPicked: true,
        ),
        StatementRow(entry: entry('SMALL'), categoryId: 7), // подсказка
        StatementRow(entry: entry('IP AIGUL'), categoryPicked: true),
        StatementRow(
          entry: entry('IP OFF'),
          categoryId: 7,
          categoryPicked: true,
          include: false,
        ),
        StatementRow(
          entry: entry('...'),
          categoryId: 7,
          categoryPicked: true,
        ), // ключ пустой
      ]),
      group(const CardTarget.skip(), <StatementRow>[
        StatementRow(
          entry: entry('IP SKIP'),
          categoryId: 7,
          categoryPicked: true,
        ),
      ]),
    ], const []);
    expect(batch.places, <String, int>{'magnum cash carry': 7});
  });

  test(
    'места пишутся вместе с операциями: ошибка — ни того, ни другого',
    () async {
      await expectLater(
        env.store.save(
          StatementImportBatch(
            entries: <StatementImportEntry>[
              StatementImportEntry(
                accountId: env.freedom,
                entry: ParsedEntry(
                  date: DateTime(2026, 12, 8),
                  amountMinor: 100000,
                  type: EntryType.expense,
                  description: 'IP AIGUL',
                ),
              ),
            ],
            // Такой категории нет — внешний ключ не пустит.
            places: <String, int>{'ip aigul': 999},
          ),
        ),
        throwsA(anything),
      );
      expect(await env.rows(), isEmpty);
      expect(await places(), isEmpty);
    },
  );
}
