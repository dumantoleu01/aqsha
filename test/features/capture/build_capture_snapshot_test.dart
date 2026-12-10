import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/features/capture/data/capture_settings_repository_impl.dart';
import 'package:aqsha/features/capture/domain/build_capture_snapshot.dart';
import 'package:aqsha/features/capture/domain/capture_settings.dart';
import 'package:aqsha/features/capture/domain/capture_snapshot.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase db;
  late BuildCaptureSnapshot build;
  late MerchantRulesRepositoryImpl rules;
  late TransactionsRepositoryImpl tx;
  late CategoriesRepositoryImpl categories;
  late int accountId;
  final DateTime now = DateTime(2026, 12, 3, 12);

  Future<int> cat(String nameRu, [EntryType type = EntryType.expense]) async =>
      (await db.select(db.categories).get())
          .firstWhere((CategoryRow c) => c.nameRu == nameRu && c.type == type)
          .id;

  Future<void> spend(int categoryId, DateTime date) => tx.createTransaction(
    accountId: accountId,
    categoryId: categoryId,
    amountMinor: 100,
    type: EntryType.expense,
    date: date,
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'capture.popupMode': 'choice',
      'capture.showRecordedToast': false,
    });
    db = AppDatabase.forTesting(NativeDatabase.memory());
    rules = MerchantRulesRepositoryImpl(db);
    tx = TransactionsRepositoryImpl(db);
    categories = CategoriesRepositoryImpl(db);
    build = BuildCaptureSnapshot(
      categories,
      tx,
      rules,
      CaptureSettingsRepositoryImpl(await SharedPreferences.getInstance()),
    );
    accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
  });
  tearDown(() => db.close());

  test('язык и настройки попадают в снимок', () async {
    final CaptureSnapshot s = await build(lang: 'kk', now: now);
    expect(s.version, 1);
    expect(s.lang, 'kk');
    expect(s.popupMode, CapturePopupMode.choice);
    expect(s.showRecordedToast, isFalse);
    expect(s.theme, 'system');
    expect(s.skin, 'tun');
  });

  test('тема приложения попадает в снимок (окошко в той же теме)', () async {
    final CaptureSnapshot s = await build(lang: 'ru', theme: 'dark', now: now);
    expect(s.theme, 'dark');
  });

  test(
    'стиль и его палитра попадают в снимок (окошко в цветах стиля)',
    () async {
      final CaptureSnapshot s = await build(
        lang: 'ru',
        skin: AppSkin.dala,
        now: now,
      );
      expect(s.skin, 'dala');
      expect(
        s.palette.light,
        const SnapshotColors(
          surface: 0xFFFFFBF4,
          ink: 0xFF2A2118,
          muted: 0xFF8A7C6A,
          accent: 0xFFC8553D,
          accentContainer: 0xFFF7E4DA,
          onAccentContainer: 0xFF713829,
        ),
      );
      expect(
        s.palette.dark,
        const SnapshotColors(
          surface: 0xFF241F19,
          ink: 0xFFF3EADC,
          muted: 0xFFA8998A,
          accent: 0xFFE07A5F,
          accentContainer: 0xFF4D3328,
          onAccentContainer: 0xFFE9AC97,
        ),
      );
    },
  );

  test('«Классика»: палитра — цвета прежней темы окошка', () async {
    final CaptureSnapshot s = await build(
      lang: 'ru',
      skin: AppSkin.classic,
      now: now,
    );
    expect(s.palette.light.surface, 0xFFF6FBF4);
    expect(s.palette.light.accent, 0xFF296A47);
    expect(s.palette.light.accentContainer, 0xFFAEF2C5);
    expect(s.palette.light.onAccentContainer, 0xFF002111);
    expect(s.palette.dark.accent, 0xFF93D5AB);
    expect(s.palette.dark.accentContainer, 0xFF085131);
    expect(s.palette.dark.onAccentContainer, 0xFFAEF2C5);
  });

  test('цвет категории — в оттенках стиля, для светлой и тёмной', () async {
    final int cafe = await cat('Кафе и рестораны');
    SnapshotCategory cafeIn(CaptureSnapshot s) =>
        s.categories.firstWhere((SnapshotCategory c) => c.id == cafe);

    final SnapshotCategory tun = cafeIn(
      await build(lang: 'ru', skin: AppSkin.tun, now: now),
    );
    expect(tun.color, 0xFFF08A24);
    expect(tun.colorDark, 0xFFFFA24A);

    final SnapshotCategory classic = cafeIn(
      await build(lang: 'ru', skin: AppSkin.classic, now: now),
    );
    expect(classic.color, 0xFFFF9800);
    expect(classic.colorDark, 0xFFFF9800);
  });

  test(
    'категории: только расходные и активные, по убыванию usage за 90 дней',
    () async {
      final int cafe = await cat('Кафе и рестораны');
      final int food = await cat('Продукты');
      final int health = await cat('Здоровье');
      await spend(cafe, now.subtract(const Duration(days: 1)));
      await spend(cafe, now.subtract(const Duration(days: 2)));
      await spend(food, now.subtract(const Duration(days: 3)));
      await spend(food, now.subtract(const Duration(days: 120))); // вне окна
      await categories.archiveCategory(health);

      final CaptureSnapshot s = await build(
        lang: 'ru',
        skin: AppSkin.classic,
        now: now,
      );
      final List<int> ids = s.categories
          .map((SnapshotCategory c) => c.id)
          .toList();
      expect(ids.take(2), <int>[cafe, food]);
      expect(ids, isNot(contains(health)));
      expect(ids, isNot(contains(await cat('Зарплата', EntryType.income))));
      expect(s.categories.first.usage, 2);
      expect(s.categories[1].usage, 1);
      expect(s.categories.first.name, 'Кафе и рестораны');
      expect(s.categories.first.symbol, 'fork.knife');
      expect(s.categories.first.color, 0xFFFF9800);
    },
  );

  test('имя категории — на языке снимка', () async {
    final CaptureSnapshot s = await build(lang: 'kk', now: now);
    expect(
      s.categories.map((SnapshotCategory c) => c.name),
      contains('Азық-түлік'),
    );
  });

  test('rules — только для категорий из снимка', () async {
    final int food = await cat('Продукты');
    final int salary = await cat('Зарплата', EntryType.income);
    await rules.remember(key: 'magnum', categoryId: food);
    await rules.remember(key: 'employer', categoryId: salary);

    final CaptureSnapshot s = await build(lang: 'ru', now: now);
    expect(s.rules, <SnapshotKey>[
      SnapshotKey(key: 'magnum', categoryId: food),
    ]);
  });

  test('keywords из category_matcher: слова словаря, id подставлены', () async {
    final CaptureSnapshot s = await build(lang: 'ru', now: now);
    final Map<String, int> kw = <String, int>{
      for (final SnapshotKey k in s.keywords) k.key: k.categoryId,
    };
    expect(kw['magnum'], await cat('Продукты'));
    expect(kw['lc waikiki'], await cat('Одежда'));
    expect(kw['yandex go'], await cat('Транспорт'));
    expect(kw['аптек*'], await cat('Здоровье')); // «*» — любое окончание
    expect(kw.containsKey('зарплат*'), isFalse); // доходная категория
  });

  test('toJson — ровно ключи контракта', () async {
    final Map<String, dynamic> json = (await build(
      lang: 'ru',
      now: now,
    )).toJson();
    expect(json.keys.toSet(), <String>{
      'version',
      'lang',
      'popupMode',
      'showRecordedToast',
      'theme',
      'skin',
      'palette',
      'categories',
      'rules',
      'keywords',
    });
    expect(json['popupMode'], 'choice');
    final Map<String, dynamic> palette =
        json['palette'] as Map<String, dynamic>;
    expect(palette.keys.toSet(), <String>{'light', 'dark'});
    for (final Object? mode in palette.values) {
      expect((mode! as Map<String, dynamic>).keys.toSet(), <String>{
        'surface',
        'ink',
        'muted',
        'accent',
        'accentContainer',
        'onAccentContainer',
      });
    }
    final Map<String, dynamic> c =
        (json['categories'] as List<dynamic>).first as Map<String, dynamic>;
    expect(c.keys.toSet(), <String>{
      'id',
      'name',
      'symbol',
      'color',
      'colorDark',
      'usage',
    });
  });
}
