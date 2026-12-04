import 'dart:convert';
import 'dart:typed_data';

import 'package:aqsha/features/data_transfer/domain/csv_columns.dart';
import 'package:aqsha/features/data_transfer/domain/csv_file_gateway.dart';
import 'package:aqsha/features/data_transfer/domain/csv_rows.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/csv_import_cubit.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/csv_import_state.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'csv_test_env.dart';
import 'csv_test_labels.dart';
import 'fake_csv_file_gateway.dart';

const String _monefy =
    'date,account,category,amount,currency,converted amount,currency,description\n'
    '03/12/2026,Наличные,Кафе и рестораны,-2500,KZT,-2500,KZT,кофе с Асель\n'
    '04/12/2026,Halyk,Цветы,-5000,KZT,-5000,KZT,\n'
    ',Наличные,Кафе и рестораны,-100,KZT,-100,KZT,без даты\n';

void main() {
  late CsvTestEnv env;
  late FakeCsvFileGateway files;

  setUp(() async {
    env = await CsvTestEnv.create();
    files = FakeCsvFileGateway(
      picked: PickedCsvFile(
        name: 'monefy_2026.csv',
        bytes: Uint8List.fromList(utf8.encode(_monefy)),
      ),
    );
  });
  tearDown(() => env.db.close());

  CsvImportCubit cubit() => CsvImportCubit(
    files,
    env.accounts,
    env.preview,
    env.import,
    aqshaHeaders: <List<String>>[csvLabelsRu.headerRow],
  );

  Future<CsvImportMapping> mapping(CsvImportCubit c) async =>
      await c.stream.firstWhere(
            (CsvImportState s) => s is CsvImportMapping && s.preview != null,
          )
          as CsvImportMapping;

  test('файл Monefy: пресет, поля, счёт по умолчанию, предпросмотр', () async {
    final CsvImportCubit c = cubit();
    c.pick();
    final CsvImportMapping s = await mapping(c);
    expect(s.fileName, 'monefy_2026.csv');
    expect(s.preset, CsvPreset.monefy);
    expect(s.fields.take(4), <CsvField>[
      CsvField.date,
      CsvField.account,
      CsvField.category,
      CsvField.amount,
    ]);
    expect(s.accountId, env.gold);
    expect(s.preview!.toImport, hasLength(2));
    expect(s.preview!.newCategoryNames, <String>['Цветы']);
    expect(s.preview!.skipped, <CsvSkipReason, int>{CsvSkipReason.noDate: 1});
    await c.close();
  });

  test('без суммы предпросмотра нет; колонку можно вернуть', () async {
    final CsvImportCubit c = cubit();
    c.pick();
    await mapping(c);

    c.setField(3, CsvField.skip);
    final CsvImportMapping without = c.state as CsvImportMapping;
    expect(without.preview, isNull);
    expect(without.fields[3], CsvField.skip);
    expect(without.ready, isFalse);

    c.setField(5, CsvField.amount); // «converted amount»
    expect((await mapping(c)).preview!.toImport, hasLength(2));
    await c.close();
  });

  test('поле у другой колонки освобождается', () async {
    final CsvImportCubit c = cubit();
    c.pick();
    await mapping(c);
    c.setField(7, CsvField.date);
    final CsvImportMapping s = c.state as CsvImportMapping;
    expect(s.fields[7], CsvField.date);
    expect(s.fields[0], CsvField.skip);
    await c.close();
  });

  test('импорт пишет операции и создаёт категории', () async {
    final CsvImportCubit c = cubit();
    c.pick();
    await mapping(c);
    c.setAccount(env.cash);
    await mapping(c);
    await c.importAll();
    expect(c.state, const CsvImportState.done(2));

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
      final CsvImportCubit c = cubit();
      await c.pick();
      expect(c.state, const CsvImportState.choose());

      files.picked = PickedCsvFile(
        name: 'x.csv',
        bytes: Uint8List.fromList(utf8.encode('\n\n')),
      );
      await c.pick();
      expect(
        c.state,
        const CsvImportState.choose(problem: CsvImportProblem.unreadable),
      );
      await c.close();
    },
  );
}
