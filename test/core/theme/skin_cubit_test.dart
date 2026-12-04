import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/skin_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<SharedPreferences> prefsWith(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues(values);
    return SharedPreferences.getInstance();
  }

  test('по умолчанию — «Түн»', () async {
    final SkinCubit cubit = SkinCubit(await prefsWith(<String, Object>{}));
    expect(cubit.state, AppSkin.tun);
    await cubit.close();
  });

  test('сохранённый стиль читается по имени', () async {
    final SkinCubit cubit = SkinCubit(
      await prefsWith(<String, Object>{'app_skin': 'dala'}),
    );
    expect(cubit.state, AppSkin.dala);
    await cubit.close();
  });

  test('незнакомое имя в хранилище → «Түн»', () async {
    final SkinCubit cubit = SkinCubit(
      await prefsWith(<String, Object>{'app_skin': 'kletka'}),
    );
    expect(cubit.state, AppSkin.tun);
    await cubit.close();
  });

  test('setSkin выдаёт стили по порядку и хранит имя, а не индекс', () async {
    final SharedPreferences prefs = await prefsWith(<String, Object>{});
    final SkinCubit cubit = SkinCubit(prefs);

    final Future<void> emitted = expectLater(
      cubit.stream,
      emitsInOrder(<AppSkin>[AppSkin.pop, AppSkin.classic]),
    );
    await cubit.setSkin(AppSkin.pop);
    await cubit.setSkin(AppSkin.classic);
    await emitted;

    expect(prefs.getString('app_skin'), 'classic');
    expect(SkinCubit(prefs).state, AppSkin.classic);
    await cubit.close();
  });
}
