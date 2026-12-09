import 'dart:convert';
import 'dart:typed_data';

import 'package:aqsha/features/data_transfer/domain/table_columns.dart';
import 'package:aqsha/features/data_transfer/domain/table_file_gateway.dart';
import 'package:aqsha/features/data_transfer/domain/table_rows.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_import_cubit.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_import_state.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'table_test_env.dart';
import 'table_test_labels.dart';
import 'fake_table_file_gateway.dart';

const String _monefy =
    'date,account,category,amount,currency,converted amount,currency,description\n'
    '03/12/2026,Наличные,Кафе и рестораны,-2500,KZT,-2500,KZT,кофе с Асель\n'
    '04/12/2026,Halyk,Цветы,-5000,KZT,-5000,KZT,\n'
    ',Наличные,Кафе и рестораны,-100,KZT,-100,KZT,без даты\n';

void main() {
  late TableTestEnv env;
  late FakeTableFileGateway files;

  setUp(() async {
    env = await TableTestEnv.create();
    files = FakeTableFileGateway(
      picked: PickedTableFile(
        name: 'monefy_2026.csv',
        bytes: Uint8List.fromList(utf8.encode(_monefy)),
      ),
    );
  });
  tearDown(() => env.db.close());

  TableImportCubit cubit() => TableImportCubit(
    files,
    env.accounts,
    env.preview,
    env.import,
    aqshaHeaders: <List<String>>[tableLabelsRu.headerRow],
  );

  Future<TableImportMapping> mapping(TableImportCubit c) async =>
      await c.stream.firstWhere(
            (TableImportState s) =>
                s is TableImportMapping && s.preview != null,
          )
          as TableImportMapping;

  test(
    'PDF-выписка банка уходит в импорт выписки',
    () async {
      final Uint8List pdf = Uint8List.fromList(utf8.encode('%PDF-1.5\n…'));
      files.picked = PickedTableFile(
        name: 'kaspi_gold_statement.pdf',
        bytes: pdf,
      );
      final TableImportCubit c = cubit();
      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Matcher>[
          isA<TableImportReading>(),
          isA<TableImportStatement>()
              .having(
                (TableImportStatement s) => s.fileName,
                'fileName',
                'kaspi_gold_statement.pdf',
              )
              .having((TableImportStatement s) => s.bytes, 'bytes', pdf),
        ]),
      );
      await c.pick();
      await states;
      await c.close();
    },
    timeout: const Timeout(Duration(seconds: 5)),
  );

  test('файл Monefy: пресет, поля, счёт по умолчанию, предпросмотр', () async {
    final TableImportCubit c = cubit();
    c.pick();
    final TableImportMapping s = await mapping(c);
    expect(s.fileName, 'monefy_2026.csv');
    expect(s.preset, TablePreset.monefy);
    expect(s.fields.take(4), <TableField>[
      TableField.date,
      TableField.account,
      TableField.category,
      TableField.amount,
    ]);
    expect(s.accountId, env.gold);
    expect(s.preview!.toImport, hasLength(2));
    expect(s.preview!.newCategoryNames, <String>['Цветы']);
    expect(s.preview!.skipped, <TableSkipReason, int>{
      TableSkipReason.noDate: 1,
    });
    await c.close();
  });

  test('без суммы предпросмотра нет; колонку можно вернуть', () async {
    final TableImportCubit c = cubit();
    c.pick();
    await mapping(c);

    c.setField(3, TableField.skip);
    final TableImportMapping without = c.state as TableImportMapping;
    expect(without.preview, isNull);
    expect(without.fields[3], TableField.skip);
    expect(without.ready, isFalse);

    c.setField(5, TableField.amount); // «converted amount»
    expect((await mapping(c)).preview!.toImport, hasLength(2));
    await c.close();
  });

  test('поле у другой колонки освобождается', () async {
    final TableImportCubit c = cubit();
    c.pick();
    await mapping(c);
    c.setField(7, TableField.date);
    final TableImportMapping s = c.state as TableImportMapping;
    expect(s.fields[7], TableField.date);
    expect(s.fields[0], TableField.skip);
    await c.close();
  });

  test('импорт пишет операции и создаёт категории', () async {
    final TableImportCubit c = cubit();
    c.pick();
    await mapping(c);
    c.setAccount(env.cash);
    await mapping(c);
    await c.importAll();
    expect(c.state, const TableImportState.done(2));

    final List<TransactionListItem> all = await env.year2026();
    expect(all, hasLength(2));
    // Halyk не нашёлся — счёт по умолчанию.
    expect(
      all
          .firstWhere((TransactionListItem t) => t.amountMinor == 500000)
          .accountName,
      'Наличные',
    );
    await c.close();
  });

  test(
    'отменили выбор — снова «Выбрать файл»; не таблица — сообщение',
    () async {
      files.picked = null;
      final TableImportCubit c = cubit();
      await c.pick();
      expect(c.state, const TableImportState.choose());

      files.picked = PickedTableFile(
        name: 'x.csv',
        bytes: Uint8List.fromList(utf8.encode('\n\n')),
      );
      await c.pick();
      expect(
        c.state,
        const TableImportState.choose(problem: TableImportProblem.unreadable),
      );
      await c.close();
    },
  );
}
