import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_skin.dart';

/// Хранит выбранный стиль приложения ([AppSkin]).
class SkinCubit extends Cubit<AppSkin> {
  SkinCubit(this._prefs) : super(AppSkin.fromName(_prefs.getString(_key)));

  final SharedPreferences _prefs;
  static const String _key = 'app_skin';

  Future<void> setSkin(AppSkin skin) async {
    await _prefs.setString(_key, skin.name);
    emit(skin);
  }
}
