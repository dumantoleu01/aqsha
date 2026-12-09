import 'dart:typed_data';

import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/import/domain/card_target.dart';
import 'package:aqsha/features/import/domain/statement_file_gateway.dart';
import 'package:aqsha/features/import/domain/statement_row.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_state.dart';
import 'package:aqsha/core/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

import 'statement_test_env.dart';

void main() {
  late StatementTestEnv env;

  setUp(() async => env = await StatementTestEnv.create());
  tearDown(() => env.db.close());

  test('PDF → чтение → предпросмотр: строки, категории, без галочки — '
      'переводы между своими', () async {
    final StatementImportCubit c = env.cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Object>[
        isA<StatementImportReading>(),
        isA<StatementImportPreview>(),
      ]),
    );
    await c.pick();
    await states;
    final StatementImportPreview s = c.state as StatementImportPreview;
    expect(s.groups, hasLength(1));
    expect(s.rows, hasLength(8));
    expect(s.groups.single.target, CardTarget.existing(env.freedom));
    expect(s.accounts.map((a) => a.name), <String>['Freedom', 'Наличные']);

    final StatementRow coffee = s.rows.first;
    expect(coffee.entry.description, 'COFFEE HUB ASTANA KZ');
    expect(coffee.categoryId, await env.category('Кафе и рестораны'));
    expect(coffee.include, isTrue);

    final StatementRow own = s.rows[1];
    expect(own.entry.description, 'Между своими счетами');
    expect(own.include, isFalse);
    expect(own.isDuplicate, isFalse);
    expect(s.includedCount, 7);
    await c.close();
  });

  test('отмена выбора — снова «Выбрать PDF» без ошибки', () async {
    env.files.picked = null;
    final StatementImportCubit c = env.cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Object>[
        isA<StatementImportReading>(),
        const StatementImportState.choose(),
      ]),
    );
    await c.pick();
    await states;
    await c.close();
  });

  test('не PDF — «не удалось распознать»', () async {
    env.files.picked = Uint8List.fromList('date,amount\n'.codeUnits);
    final StatementImportCubit c = env.cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Object>[
        isA<StatementImportReading>(),
        const StatementImportState.choose(
          problem: StatementImportProblem.notPdf,
        ),
      ]),
    );
    await c.pick();
    await states;
    await c.close();
  });

  test('окно выбора файла не открылось — «не получилось открыть»', () async {
    env.files.error = const StatementFileException('denied');
    final StatementImportCubit c = env.cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Object>[
        isA<StatementImportReading>(),
        const StatementImportState.choose(
          problem: StatementImportProblem.unreadable,
        ),
      ]),
    );
    await c.pick();
    await states;
    await c.close();
  });

  test('нет ни одного счёта — «сначала добавьте счёт»', () async {
    await env.db.close();
    env = await StatementTestEnv.create(withAccounts: false);
    final StatementImportCubit c = env.cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Object>[
        isA<StatementImportReading>(),
        const StatementImportState.choose(
          problem: StatementImportProblem.noAccount,
        ),
      ]),
    );
    await c.pick();
    await states;
    await c.close();
  });

  test('текст без операций — экран с текстом для разработчика', () async {
    env.reader.text = 'Какой-то другой документ\n';
    final StatementImportCubit c = env.cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Object>[
        isA<StatementImportReading>(),
        const StatementImportState.unrecognized(
          rawText: 'Какой-то другой документ\n',
        ),
      ]),
    );
    await c.pick();
    await states;
    await c.close();
  });

  test('PDF из «Данные → Импорт» разбирается сразу', () async {
    final StatementImportCubit c = env.cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Object>[
        isA<StatementImportReading>(),
        isA<StatementImportPreview>().having(
          (StatementImportPreview s) => s.rows.length,
          'rows',
          8,
        ),
      ]),
    );
    await c.open(fakePdf);
    await states;
    await c.close();
  });

  test('галочка, категория и счёт меняют состояние', () async {
    final StatementImportCubit c = env.cubit();
    await c.pick();
    final int shops = await env.category('Продукты');

    c.setIncluded(0, 0, false);
    c.setIncluded(0, 1, true);
    c.setCategory(0, 2, shops);
    await c.setCardTarget(0, CardTarget.existing(env.cash));

    final StatementImportPreview s = c.state as StatementImportPreview;
    expect(s.rows[0].include, isFalse);
    expect(s.rows[1].include, isTrue);
    expect(s.rows[2].categoryId, shops);
    expect(s.groups.single.target, CardTarget.existing(env.cash));
    await c.close();
  });

  test(
    '«Импортировать» пишет отмеченные строки, второй разбор — все дубли',
    () async {
      final StatementImportCubit c = env.cubit();
      await c.pick();
      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Object>[
          isA<StatementImportPreview>().having(
            (StatementImportPreview s) => s.importing,
            'importing',
            isTrue,
          ),
          const StatementImportState.done(7),
        ]),
      );
      await c.importAll();
      await states;
      await c.close();

      final List<TransactionRow> saved = await env.rows();
      expect(saved, hasLength(7));
      expect(
        saved.map((TransactionRow t) => t.source).toSet(),
        <TransactionSource>{TransactionSource.import},
      );
      expect(
        saved.every(
          (TransactionRow t) =>
              t.accountId == env.freedom && t.importHash != null,
        ),
        isTrue,
      );

      final StatementImportCubit again = env.cubit();
      await again.pick();
      final StatementImportPreview s = again.state as StatementImportPreview;
      expect(
        s.rows
            .where(
              (StatementRow r) => r.entry.description != 'Между своими счетами',
            )
            .every((StatementRow r) => r.isDuplicate),
        isTrue,
      );
      expect(s.includedCount, 0);
      await again.close();
    },
  );

  test('ничего не отмечено — «Импортировать» ничего не делает', () async {
    final StatementImportCubit c = env.cubit();
    await c.pick();
    final StatementImportPreview s = c.state as StatementImportPreview;
    for (int i = 0; i < s.rows.length; i++) {
      c.setIncluded(0, i, false);
    }
    await c.importAll();
    expect(c.state, isA<StatementImportPreview>());
    expect(await env.rows(), isEmpty);
    await c.close();
  });
}

extension on StatementImportPreview {
  /// Строки единственной карты старой фикстуры.
  List<StatementRow> get rows => groups.single.rows;
}
