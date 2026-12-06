import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/domain/captured_payment.dart';
import 'package:aqsha/features/capture/domain/save_captured_payment.dart';
import 'package:drift/drift.dart' show Value;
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
    String? merchant = 'MAGNUM Cash&Carry',
    int? categoryId,
    bool remember = false,
    DateTime? createdAt,
    CaptureDecider? decidedBy,
    String? note,
  }) => walletPayment(
    id: id,
    merchant: merchant,
    categoryId: categoryId,
    remember: remember,
    createdAt: createdAt ?? at,
    decidedBy: decidedBy,
    note: note,
  );

  group('дубли', () {
    test('тот же id без категории → пропуск', () async {
      await env.save(wallet());
      expect(await env.save(wallet()), CaptureOutcome.duplicate);
      expect(await env.transactions(), hasLength(1));
    });

    test(
      'тот же id с категорией подтверждает черновик и учит правило',
      () async {
        await env.save(wallet(merchant: 'ИП Ромашка'));
        final CaptureOutcome r = await env.save(
          wallet(merchant: 'ИП Ромашка', categoryId: cafe, remember: true),
        );
        final TransactionRow t = (await env.transactions()).single;
        expect(r, CaptureOutcome.confirmedExisting);
        expect(t.status, TransactionStatus.confirmed);
        expect(t.categoryId, cafe);
        expect(await env.rules.findCategoryId('ип ромашка'), cafe);
      },
    );

    test(
      'тот же id, уже подтверждена, категория не от пользователя → пропуск',
      () async {
        await env.save(wallet(categoryId: cafe));
        expect(
          await env.save(
            wallet(categoryId: food, decidedBy: CaptureDecider.rule),
          ),
          CaptureOutcome.duplicate,
        );
        expect((await env.transactions()).single.categoryId, cafe);
      },
    );

    test(
      '«Другая категория» в окошке: меняет категорию, правило остаётся',
      () async {
        await env.rules.remember(key: 'magnum cash carry', categoryId: cafe);
        await env.save(wallet(decidedBy: CaptureDecider.rule));
        final CaptureOutcome r = await env.save(
          wallet(categoryId: food, decidedBy: CaptureDecider.user),
        );
        final TransactionRow t = (await env.transactions()).single;
        expect(r, CaptureOutcome.recategorized);
        expect(t.status, TransactionStatus.confirmed);
        expect(t.categoryId, food);
        expect(await env.rules.findCategoryId('magnum cash carry'), cafe);
      },
    );

    test(
      'заметка пришла повтором → заметка обновлена, категория и правило те же',
      () async {
        await env.rules.remember(key: 'magnum cash carry', categoryId: cafe);
        await env.save(wallet(decidedBy: CaptureDecider.rule));
        final CaptureOutcome r = await env.save(
          wallet(
            categoryId: cafe,
            decidedBy: CaptureDecider.rule,
            note: 'бензин',
          ),
        );
        final TransactionRow t = (await env.transactions()).single;
        expect(r, CaptureOutcome.noteUpdated);
        expect(t.note, 'бензин');
        expect(t.categoryId, cafe);
        expect(t.status, TransactionStatus.confirmed);
        expect(await env.rules.findCategoryId('magnum cash carry'), cafe);
      },
    );

    test('заметка у черновика: черновик остаётся черновиком', () async {
      await env.save(wallet(merchant: 'ИП Ромашка'));
      final CaptureOutcome r = await env.save(
        wallet(merchant: 'ИП Ромашка', note: 'цветы маме'),
      );
      final TransactionRow t = (await env.transactions()).single;
      expect(r, CaptureOutcome.noteUpdated);
      expect(t.note, 'цветы маме');
      expect(t.status, TransactionStatus.draft);
    });

    test('заметка и другая категория в одном повторе → обе', () async {
      await env.save(wallet(categoryId: cafe));
      final CaptureOutcome r = await env.save(
        wallet(
          categoryId: food,
          decidedBy: CaptureDecider.user,
          note: 'продукты домой',
        ),
      );
      final TransactionRow t = (await env.transactions()).single;
      expect(r, CaptureOutcome.recategorized);
      expect(t.categoryId, food);
      expect(t.note, 'продукты домой');
    });

    test('та же заметка повтором → пропуск', () async {
      await env.save(wallet(categoryId: cafe, note: 'бензин'));
      expect(
        await env.save(wallet(categoryId: cafe, note: 'бензин')),
        CaptureOutcome.duplicate,
      );
    });

    test('пользователь выбрал ту же категорию → пропуск', () async {
      await env.save(wallet(categoryId: cafe));
      expect(
        await env.save(
          wallet(categoryId: cafe, decidedBy: CaptureDecider.user),
        ),
        CaptureOutcome.duplicate,
      );
    });

    test(
      'другой триггер: та же сумма ±5 минут → вторая запись не создаётся',
      () async {
        await env.save(wallet());
        final CaptureOutcome r = await env.save(
          CapturedPayment(
            id: 'N1',
            kind: CaptureKind.notification,
            createdAt: at.add(const Duration(minutes: 4)),
            app: 'Kaspi.kz',
            title: 'Kaspi Gold',
            body: 'Покупка 3 500 ₸ в MAGNUM',
          ),
        );
        expect(r, CaptureOutcome.duplicate);
        expect(await env.transactions(), hasLength(1));
      },
    );

    test('та же сумма, но через 6 минут → это другая покупка', () async {
      await env.save(wallet());
      await env.save(
        wallet(id: 'B', createdAt: at.add(const Duration(minutes: 6))),
      );
      expect(await env.transactions(), hasLength(2));
    });

    test('запись из выписки рядом по времени не считается дублем', () async {
      await env.db
          .into(env.db.transactions)
          .insert(
            TransactionsCompanion.insert(
              accountId: kaspi,
              amountMinor: 350000,
              type: EntryType.expense,
              date: at,
              source: const Value<TransactionSource>(TransactionSource.import),
            ),
          );
      expect(await env.save(wallet()), CaptureOutcome.drafted);
    });
  });
}
