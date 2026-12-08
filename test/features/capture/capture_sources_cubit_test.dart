import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/capture/data/source_accounts_repository_impl.dart';
import 'package:aqsha/features/capture/domain/capture_bank_source.dart';
import 'package:aqsha/features/capture/presentation/cubit/capture_sources_cubit.dart';
import 'package:aqsha/features/capture/presentation/cubit/capture_sources_state.dart';
import 'package:aqsha/features/merchant_rules/domain/merchant_key.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late SourceAccountsRepositoryImpl sources;
  late int kaspi;
  late int freedom;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    sources = SourceAccountsRepositoryImpl(db);
    Future<int> account(String name) => db
        .into(db.accounts)
        .insert(AccountsCompanion.insert(name: name, type: AccountType.card));
    kaspi = await account('Kaspi Gold');
    freedom = await account('Freedom');
  });
  tearDown(() => db.close());

  CaptureSourcesCubit cubit() =>
      CaptureSourcesCubit(AccountsRepositoryImpl(db), sources);

  Matcher loaded(Map<CaptureBankSource, int?> assigned) =>
      isA<CaptureSourcesLoaded>()
          .having(
            (CaptureSourcesLoaded s) =>
                s.accounts.map((Account a) => a.id).toSet(),
            'accounts',
            <int>{kaspi, freedom},
          )
          .having((CaptureSourcesLoaded s) => s.assigned, 'assigned', assigned);

  test('ключи источников — нормализованные имена карт и приложений', () {
    expect(CaptureBankSource.kaspi.sourceKeys, <String>[
      MerchantKey.normalize('Kaspi Gold'),
      MerchantKey.normalize('Kaspi.kz'),
    ]);
    expect(CaptureBankSource.freedom.sourceKeys, <String>[
      MerchantKey.normalize('Freedom'),
    ]);
    expect(CaptureBankSource.halyk.sourceKeys, <String>[
      MerchantKey.normalize('Halyk'),
      MerchantKey.normalize('kz.kkb.homebank'),
    ]);
  });

  test('загружает счета и текущие привязки', () async {
    await sources.save(sourceKey: 'kaspi gold', accountId: kaspi);
    final CaptureSourcesCubit c = cubit();
    await expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loaded(<CaptureBankSource, int?>{
          CaptureBankSource.kaspi: kaspi,
          CaptureBankSource.freedom: null,
          CaptureBankSource.halyk: null,
        }),
      ]),
    );
    await c.close();
  });

  test('assign привязывает все ключи банка к счёту', () async {
    final CaptureSourcesCubit c = cubit();
    await c.stream.first;
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loaded(<CaptureBankSource, int?>{
          CaptureBankSource.kaspi: freedom,
          CaptureBankSource.freedom: null,
          CaptureBankSource.halyk: null,
        }),
      ]),
    );
    await c.assign(CaptureBankSource.kaspi, freedom);
    await states;
    expect(await sources.findAccountId('kaspi gold'), freedom);
    expect(await sources.findAccountId('kaspi kz'), freedom);
    await c.close();
  });
}
