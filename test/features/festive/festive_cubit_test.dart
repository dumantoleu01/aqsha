import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/skin_cubit.dart';
import 'package:aqsha/features/festive/data/festive_memory_prefs.dart';
import 'package:aqsha/features/festive/presentation/cubit/festive_cubit.dart';
import 'package:aqsha/features/festive/presentation/cubit/festive_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences prefs;
  late SkinCubit skins;
  late DateTime now;
  final List<FestiveCubit> made = <FestiveCubit>[];

  Future<void> init({String skin = 'tun'}) async {
    SharedPreferences.setMockInitialValues(<String, Object>{'app_skin': skin});
    prefs = await SharedPreferences.getInstance();
    skins = SkinCubit(prefs);
  }

  /// Кубит «на дату» [now]; новый — как после перезапуска приложения.
  Future<FestiveCubit> cubit() async {
    final FestiveCubit c = FestiveCubit(
      skins,
      FestiveMemoryPrefs(prefs),
      clock: () => now,
    );
    made.add(c);
    await c.check();
    return c;
  }

  tearDown(() async {
    for (final FestiveCubit c in made) {
      await c.close();
    }
    made.clear();
    await skins.close();
  });

  test('вне праздников — тишина', () async {
    await init();
    now = DateTime(2026, 12, 6);
    expect((await cubit()).state, const FestiveQuiet());
  });

  test('16 декабря предлагается «Тәуелсіздік»', () async {
    await init();
    now = DateTime(2026, 12, 16);
    expect(
      (await cubit()).state,
      const FestiveOffer(skin: AppSkin.tauelsizdik, season: 'tauelsizdik-2026'),
    );
  });

  test('«Включить» ставит стиль, после окна возвращается прежний', () async {
    await init(skin: 'dala');
    now = DateTime(2026, 12, 15);
    final FestiveCubit c = await cubit();
    await c.accept();
    expect(skins.state, AppSkin.tauelsizdik);
    expect(c.state, const FestiveQuiet());

    now = DateTime(2026, 12, 18);
    await (await cubit()).check();
    expect(skins.state, AppSkin.dala);
  });

  test('«Не сейчас» — больше не предлагается в этот сезон', () async {
    await init();
    now = DateTime(2026, 12, 21);
    final FestiveCubit c = await cubit();
    await c.dismiss();
    expect(c.state, const FestiveQuiet());

    now = DateTime(2027, 1, 3);
    expect((await cubit()).state, const FestiveQuiet());
    // В следующий Новый год — снова.
    now = DateTime(2027, 12, 22);
    expect((await cubit()).state, isA<FestiveOffer>());
  });

  test('из «Тәуелсіздік» в «Жаңа жыл»: потом возвращается самый первый стиль', () async {
    await init(skin: 'pop');
    now = DateTime(2026, 12, 14);
    await (await cubit()).accept();

    now = DateTime(2026, 12, 20);
    final FestiveCubit newYear = await cubit();
    // «Тәуелсіздік» уже кончилась — сначала вернулся «Pop», потом предложение.
    expect(skins.state, AppSkin.pop);
    expect(newYear.state, isA<FestiveOffer>());
    await newYear.accept();
    expect(skins.state, AppSkin.janaJyl);

    now = DateTime(2027, 1, 11);
    await cubit();
    expect(skins.state, AppSkin.pop);
  });

  test('стиль, выбранный вручную, после праздника не трогаем', () async {
    await init();
    now = DateTime(2026, 12, 22);
    final FestiveCubit c = await cubit();
    await skins.setSkin(AppSkin.janaJyl);
    await Future<void>.delayed(Duration.zero); // событие потока стиля
    // Стиль уже праздничный — баннер прячется.
    expect(c.state, const FestiveQuiet());

    now = DateTime(2027, 1, 12);
    await cubit();
    expect(skins.state, AppSkin.janaJyl);
  });

  test('включил баннером, потом сам сменил стиль — после окна не трогаем', () async {
    await init();
    now = DateTime(2026, 12, 15);
    await (await cubit()).accept();
    await skins.setSkin(AppSkin.qara);

    now = DateTime(2026, 12, 19);
    await cubit();
    expect(skins.state, AppSkin.qara);
  });
}
