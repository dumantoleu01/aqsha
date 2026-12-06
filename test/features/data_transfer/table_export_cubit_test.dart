import 'dart:convert';

import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/data_transfer/domain/table_export_period.dart';
import 'package:aqsha/features/data_transfer/domain/export_transactions_csv.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_export_cubit.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_export_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'table_test_env.dart';
import 'table_test_labels.dart';
import 'fake_table_file_gateway.dart';

void main() {
  late TableTestEnv env;
  late FakeTableFileGateway files;

  setUp(() async {
    env = await TableTestEnv.create();
    files = FakeTableFileGateway();
    for (final int day in <int>[1, 2, 3]) {
      await env.transactions.createTransaction(
        accountId: env.gold,
        amountMinor: 100000 * day,
        type: EntryType.expense,
        date: DateTime(2026, 12, day, 12),
      );
    }
  });
  tearDown(() => env.db.close());

  TableExportCubit cubit() => TableExportCubit(
    ExportTransactionsCsv(env.transactions),
    files,
    clock: () => DateTime(2026, 12, 4, 10),
  );

  test('этот год: сохраняет aqsha_2026.csv в UTF-8 с BOM', () async {
    final TableExportCubit c = cubit();
    expect(c.state.period, TableExportPeriod.thisYear);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<TableExportState>[
        const TableExportState(busy: true),
        const TableExportState(outcome: TableExportOutcome.saved, exported: 3),
      ]),
    );
    await c.export(tableLabelsRu);
    await states;

    final List<int> bytes = files.saved['aqsha_2026.csv']!;
    expect(bytes.take(3), <int>[0xEF, 0xBB, 0xBF]);
    final String text = utf8.decode(bytes.skip(3).toList());
    expect(text.split('\r\n').where((String l) => l.isNotEmpty), hasLength(4));
    await c.close();
  });

  test('за период без операций — сообщение, файл не сохраняется', () async {
    final TableExportCubit c = cubit()..setPeriod(TableExportPeriod.lastYear);
    await c.export(tableLabelsRu);
    expect(c.state.outcome, TableExportOutcome.empty);
    expect(files.saved, isEmpty);
    await c.close();
  });

  test('отменили сохранение — без сообщения об успехе', () async {
    files.saveResult = false;
    final TableExportCubit c = cubit();
    await c.export(tableLabelsRu);
    expect(c.state.outcome, TableExportOutcome.cancelled);
    await c.close();
  });

  test('свой период: даты и имя файла', () async {
    final TableExportCubit c = cubit()
      ..setCustomRange(DateTime(2026, 12, 2), DateTime(2026, 12, 3));
    expect(c.state.period, TableExportPeriod.custom);
    await c.export(tableLabelsRu);
    expect(c.state.exported, 2);
    expect(files.saved.keys, <String>['aqsha_2026-12-02_2026-12-03.csv']);
    await c.close();
  });

  test('сообщение показано — сбрасывается', () async {
    final TableExportCubit c = cubit();
    await c.export(tableLabelsRu);
    c.outcomeShown();
    expect(c.state.outcome, isNull);
    await c.close();
  });
}
