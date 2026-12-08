import 'dart:convert';

import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/xlsx/xlsx_book.dart';
import 'package:aqsha/core/xlsx/xlsx_reader.dart';
import 'package:aqsha/core/xlsx/xlsx_writer.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/data_transfer/domain/export_format.dart';
import 'package:aqsha/features/data_transfer/domain/export_workbook.dart';
import 'package:aqsha/features/data_transfer/domain/workbook_labels.dart';
import 'package:aqsha/features/data_transfer/presentation/workbook_label_texts.dart';
import 'package:aqsha/features/payments/data/payments_repository_impl.dart';
import 'package:aqsha/features/data_transfer/domain/table_export_period.dart';
import 'package:aqsha/features/data_transfer/domain/export_transactions_csv.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_export_cubit.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_export_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'table_test_env.dart';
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
    ExportWorkbook(
      env.transactions,
      env.accounts,
      env.categories,
      BudgetsRepositoryImpl(env.db),
      PaymentsRepositoryImpl(env.db),
      encode: (XlsxBook b) async => encodeXlsx(b),
      clock: () => DateTime(2026, 12, 4, 10),
    ),
    files,
    clock: () => DateTime(2026, 12, 4, 10),
  );

  final WorkbookLabels ru = workbookLabelsFor('ru');

  test('по умолчанию Excel: aqsha_2026.xlsx, расходы — своим листом', () async {
    final TableExportCubit c = cubit();
    expect(c.state.format, ExportFormat.xlsx);
    expect(c.state.period, TableExportPeriod.thisYear);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<TableExportState>[
        const TableExportState(busy: true),
        const TableExportState(outcome: TableExportOutcome.saved, exported: 3),
      ]),
    );
    await c.export(ru);
    await states;

    final XlsxBook book = decodeXlsx(files.saved['aqsha_2026.xlsx']!);
    expect(book.sheet('Расходы')!.rows, hasLength(4));
    await c.close();
  });

  test('CSV: сохраняет aqsha_2026.csv в UTF-8 с BOM', () async {
    final TableExportCubit c = cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<TableExportState>[
        const TableExportState(format: ExportFormat.csv),
        const TableExportState(format: ExportFormat.csv, busy: true),
        const TableExportState(
          format: ExportFormat.csv,
          outcome: TableExportOutcome.saved,
          exported: 3,
        ),
      ]),
    );
    c.setFormat(ExportFormat.csv);
    await c.export(ru);
    await states;

    final List<int> bytes = files.saved['aqsha_2026.csv']!;
    expect(bytes.take(3), <int>[0xEF, 0xBB, 0xBF]);
    final String text = utf8.decode(bytes.skip(3).toList());
    expect(text.split('\r\n').where((String l) => l.isNotEmpty), hasLength(4));
    await c.close();
  });

  test('за период без операций — сообщение, файл не сохраняется', () async {
    final TableExportCubit c = cubit()..setPeriod(TableExportPeriod.lastYear);
    await c.export(ru);
    expect(c.state.outcome, TableExportOutcome.empty);
    expect(files.saved, isEmpty);
    await c.close();
  });

  test('отменили сохранение — без сообщения об успехе', () async {
    files.saveResult = false;
    final TableExportCubit c = cubit();
    await c.export(ru);
    expect(c.state.outcome, TableExportOutcome.cancelled);
    await c.close();
  });

  test('свой период: даты и имя файла', () async {
    final TableExportCubit c = cubit()
      ..setFormat(ExportFormat.csv)
      ..setCustomRange(DateTime(2026, 12, 2), DateTime(2026, 12, 3));
    expect(c.state.period, TableExportPeriod.custom);
    await c.export(ru);
    expect(c.state.exported, 2);
    expect(files.saved.keys, <String>['aqsha_2026-12-02_2026-12-03.csv']);
    await c.close();
  });

  test('«Поделиться»: файл уходит в окно отправки, а не сохраняется', () async {
    final TableExportCubit c = cubit();
    await c.export(ru, share: true);
    expect(c.state.outcome, TableExportOutcome.shared);
    expect(files.shared.keys, <String>['aqsha_2026.xlsx']);
    expect(files.saved, isEmpty);
    expect(decodeXlsx(files.shared['aqsha_2026.xlsx']!).sheets, isNotEmpty);
    await c.close();
  });

  test('окно «Поделиться» закрыли — без сообщения', () async {
    files.shareResult = false;
    final TableExportCubit c = cubit()..setFormat(ExportFormat.csv);
    await c.export(ru, share: true);
    expect(c.state.outcome, TableExportOutcome.cancelled);
    await c.close();
  });

  test('сообщение показано — сбрасывается', () async {
    final TableExportCubit c = cubit();
    await c.export(ru);
    c.outcomeShown();
    expect(c.state.outcome, isNull);
    await c.close();
  });
}
