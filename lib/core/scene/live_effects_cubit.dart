import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_motion.dart';

/// «Живые эффекты»: снег, искры и экран «Записано». Включены, пока
/// человек не выключит их в «Настройки → Стиль».
class LiveEffectsCubit extends Cubit<bool> {
  LiveEffectsCubit(this._prefs) : super(_prefs.getBool(_key) ?? true);

  final SharedPreferences _prefs;
  static const String _key = 'live_effects';

  Future<void> setEnabled(bool enabled) async {
    await _prefs.setBool(_key, enabled);
    emit(enabled);
  }
}

/// Включены ли живые эффекты на этом экране. Без [LiveEffectsCubit] в
/// дереве (тесты, превью) — выключены; «Уменьшить движение» здесь не
/// учитывается — его смотрит сама сцена.
bool liveEffectsOf(BuildContext context) =>
    context.watch<LiveEffectsCubit?>()?.state ?? false;

/// Только для «фотоаппарата» (test/tool): бесконечные украшения (сцена,
/// гирлянда, шар «+») стоят неподвижным кадром — иначе кадр не
/// «досыпается». В приложении всегда `false`.
bool ambientFrozenForTests = false;

/// Можно ли здесь крутить бесконечные украшения: «Живые эффекты» включены,
/// движение не уменьшено и это не «фотоаппарат».
bool ambientMotionOf(BuildContext context) =>
    liveEffectsOf(context) &&
    !AppMotion.reduced(context) &&
    !ambientFrozenForTests;
