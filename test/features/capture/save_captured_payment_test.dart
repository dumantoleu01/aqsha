import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/domain/captured_payment.dart';
import 'package:aqsha/features/capture/domain/save_captured_payment.dart';
import 'package:flutter_test/flutter_test.dart';

import 'capture_test_env.dart';

void main() {
  late CaptureTestEnv env;
  late int kaspi;
  late int food;
  late int cafe;
  final DateTime at = DateTime(2026, 12, 3, 14, 32);

  setUp(() async {
    env = CaptureTestEnv();
    kaspi = await env.account('Kaspi Gold', AccountType.card);
    food = await env.categoryId('Продукты', EntryType.expense);
    cafe = await env.categoryId('Кафе и рестораны', EntryType.expense);
  });
  tearDown(() => env.dispose());

  CapturedPayment wallet({
    String id = 'A',
    double? amount = 3500,
    String? merchant = 'MAGNUM Cash&Carry',
    int? categoryId,
    bool remember = false,
    DateTime? createdAt,
    String? note,
  }) => walletPayment(
    id: id,
    amount: amount,
    merchant: merchant,
    categoryId: categoryId,
    remember: remember,
    createdAt: createdAt ?? at,
    note: note,
  );

  test(
    'wallet с категорией → подтверждено, walletPay, сумма в тиынах',
    () async {
      final CaptureOutcome r = await env.save(
        wallet(categoryId: cafe, amount: 1250.5),
      );
      final TransactionRow t = (await env.transactions()).single;
      expect(r, CaptureOutcome.recorded);
      expect(t.status, TransactionStatus.confirmed);
      expect(t.source, TransactionSource.walletPay);
      expect(t.amountMinor, 125050);
      expect(t.categoryId, cafe);
      expect(t.accountId, kaspi);
      expect(t.importHash, 'cap:A');
      expect(t.merchant, 'MAGNUM Cash&Carry');
      expect(t.date, at);
    },
  );

  test('remember + категория + продавец → правило по ключу, hits++', () async {
    await env.save(wallet(id: 'A', categoryId: cafe, remember: true));
    await env.save(
      wallet(
        id: 'B',
        categoryId: cafe,
        remember: true,
        createdAt: at.add(const Duration(hours: 1)),
      ),
    );
    expect(await env.rules.findCategoryId('magnum cash carry'), cafe);
    expect((await env.rules.watchRules().first).single.hits, 2);
  });

  test(
    'без категории, но есть правило → подтверждено категорией правила',
    () async {
      await env.rules.remember(key: 'magnum cash carry', categoryId: cafe);
      final CaptureOutcome r = await env.save(wallet());
      final TransactionRow t = (await env.transactions()).single;
      expect(r, CaptureOutcome.recorded);
      expect(t.status, TransactionStatus.confirmed);
      expect(t.categoryId, cafe);
    },
  );

  test('confirmByRule: false → черновик с подсказкой из правила', () async {
    await env.rules.remember(key: 'magnum cash carry', categoryId: cafe);
    final CaptureOutcome r = await env.save(wallet(), confirmByRule: false);
    final TransactionRow t = (await env.transactions()).single;
    expect(r, CaptureOutcome.drafted);
    expect(t.status, TransactionStatus.draft);
    expect(t.categoryId, cafe);
  });

  test(
    'без категории и правила → черновик с подсказкой category_matcher',
    () async {
      final CaptureOutcome r = await env.save(wallet());
      final TransactionRow t = (await env.transactions()).single;
      expect(r, CaptureOutcome.drafted);
      expect(t.status, TransactionStatus.draft);
      expect(t.categoryId, food); // magnum → Продукты
    },
  );

  test(
    'неизвестное место → черновик без категории, правило не создаётся',
    () async {
      await env.save(wallet(merchant: 'ИП Ромашка', remember: true));
      final TransactionRow t = (await env.transactions()).single;
      expect(t.status, TransactionStatus.draft);
      expect(t.categoryId, isNull);
      expect(await env.rules.watchRules().first, isEmpty);
    },
  );

  test(
    'сумма null или 0 → черновик с суммой 0 и пометкой «уточнить сумму»',
    () async {
      await env.save(wallet(id: 'A', amount: null, categoryId: cafe));
      await env.save(
        wallet(id: 'B', amount: 0, createdAt: at.add(const Duration(hours: 1))),
      );
      final List<TransactionRow> all = await env.transactions();
      expect(all, hasLength(2));
      for (final TransactionRow t in all) {
        expect(t.amountMinor, 0);
        expect(t.status, TransactionStatus.draft);
        expect(t.note, SaveCapturedPayment.missingAmountNote);
      }
    },
  );

  test('заметка из окошка → заметка операции, продавец остаётся', () async {
    await env.save(wallet(categoryId: cafe, note: '  кофе с Асель '));
    final TransactionRow t = (await env.transactions()).single;
    expect(t.note, 'кофе с Асель');
    expect(t.merchant, 'MAGNUM Cash&Carry');
  });

  test('пустая заметка не записывается', () async {
    await env.save(wallet(categoryId: cafe, note: '   '));
    expect((await env.transactions()).single.note, isNull);
  });

  test('чужая или несуществующая категория из файла игнорируется', () async {
    final int salary = await env.categoryId('Зарплата', EntryType.income);
    await env.save(wallet(id: 'A', merchant: 'X', categoryId: salary));
    await env.save(
      wallet(
        id: 'B',
        merchant: 'Y',
        categoryId: 9999,
        createdAt: at.add(const Duration(hours: 1)),
      ),
    );
    for (final TransactionRow t in await env.transactions()) {
      expect(t.status, TransactionStatus.draft);
      expect(t.categoryId, isNull);
    }
  });

  group('notification', () {
    CapturedPayment push(String app, String body) => CapturedPayment(
      id: 'P-$body',
      kind: CaptureKind.notification,
      createdAt: at,
      app: app,
      title: 'Банк',
      body: body,
    );

    test('распознан → autoPush, тип и описание из парсера', () async {
      final CaptureOutcome r = await env.save(
        push('Kaspi.kz', 'Пополнение 50 000 ₸'),
      );
      final TransactionRow t = (await env.transactions()).single;
      expect(r, CaptureOutcome.drafted);
      expect(t.source, TransactionSource.autoPush);
      expect(t.type, EntryType.income);
      expect(t.amountMinor, 5000000);
      expect(t.note, 'Пополнение 50 000 ₸');
    });

    test('не распознан или банк неизвестен → не сохраняется', () async {
      expect(
        await env.save(push('Kaspi.kz', 'Скидки 30%!')),
        CaptureOutcome.unrecognized,
      );
      expect(
        await env.save(push('Telegram', 'Покупка 100 ₸')),
        CaptureOutcome.unrecognized,
      );
      expect(await env.transactions(), isEmpty);
    });
  });

  test('нет ни одного счёта → не сохраняется', () async {
    await (env.db.delete(env.db.accounts)).go();
    expect(await env.save(wallet()), CaptureOutcome.noAccount);
    expect(await env.transactions(), isEmpty);
  });
}
