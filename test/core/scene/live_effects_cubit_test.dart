import 'package:aqsha/core/scene/live_effects_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('по умолчанию эффекты включены; выключение переживает перезапуск', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final LiveEffectsCubit cubit = LiveEffectsCubit(prefs);
    expect(cubit.state, isTrue);

    final Future<void> emitted = expectLater(cubit.stream, emits(false));
    await cubit.setEnabled(false);
    await emitted;

    expect(LiveEffectsCubit(prefs).state, isFalse);
    await cubit.close();
  });
}
