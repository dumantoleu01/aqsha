import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/import/domain/statement_group.dart';
import 'package:aqsha/features/import/domain/statement_row.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_state.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';

import 'statement_test_env.dart';

/// Черновик автозаписи, который нашла выписка: банк подтвердил трату.
void main() {
  late StatementTestEnv env;
  late int draft;

  setUp(() async {
    env = await StatementTestEnv.create();
    // В выписке: 07.12.2026 −4 090 ₸ «IP DINARA TARAZ KZ».
    draft = await env.db
        .into(env.db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: env.freedom,
            amountMinor: 409000,
            type: EntryType.expense,
            date: DateTime(2026, 12, 7, 13),
            merchant: const Value<String?>('Ip Dinara'),
            source: const Value<TransactionSource>(TransactionSource.walletPay),
            status: const Value<TransactionStatus>(TransactionStatus.draft),
          ),
        );
  });
  tearDown(() => env.db.close());

  Future<StatementImportCubit> previewed() async {
    final StatementImportCubit c = env.cubit();
    await c.pick();
    return c;
  }

  Future<List<TransactionRow>> sameAmount() async => (await env.rows())
      .where((TransactionRow t) => t.amountMinor == 409000)
      .toList();

  test('строка — дубль, черновик после записи подтверждён', () async {
    final StatementImportCubit c = await previewed();
    await c.importAll();
    await c.close();

    final List<TransactionRow> rows = await sameAmount();
    expect(rows, hasLength(1));
    expect(rows.single.id, draft);
    expect(rows.single.status, TransactionStatus.confirmed);
  });

  test(
    'галочку у строки поставили — строка пишется, черновик остаётся',
    () async {
      final StatementImportCubit c = await previewed();
      final List<StatementGroup> groups =
          (c.state as StatementImportPreview).groups;
      final int row = groups[0].rows.indexWhere(
        (StatementRow r) => r.entry.amountMinor == 409000,
      );
      c.setIncluded(0, row, true);
      await c.importAll();
      await c.close();

      final List<TransactionRow> rows = await sameAmount();
      expect(rows, hasLength(2));
      expect(
        rows.firstWhere((TransactionRow t) => t.id == draft).status,
        TransactionStatus.draft,
      );
    },
  );
}
