import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_cubit.dart';
import '../../domain/festive_memory.dart';
import '../../domain/festive_window.dart';
import 'festive_state.dart';

/// Праздничные стили по датам: в окно праздника предлагает стиль баннером
/// (включает человек), а когда окно кончилось — возвращает стиль, который
/// был до баннера. Стиль, выбранный вручную, не трогает.
class FestiveCubit extends Cubit<FestiveState> {
  FestiveCubit(this._skins, this._memory, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(const FestiveQuiet()) {
    _skinChanges = _skins.stream.listen((_) => _offer());
  }

  final SkinCubit _skins;
  final FestiveMemory _memory;
  final DateTime Function() _clock;
  late final StreamSubscription<AppSkin> _skinChanges;

  /// При запуске и возвращении в приложение: вернуть прежний стиль после
  /// окна и решить, нужен ли баннер.
  Future<void> check() async {
    await _restoreAfterWindow();
    _offer();
  }

  /// «Включить»: запомнить стиль до праздника и поставить праздничный.
  Future<void> accept() async {
    final FestiveState offer = state;
    if (offer is! FestiveOffer) return;
    final AppSkin current = _skins.state;
    final String? applied = _memory.appliedSeason;
    final bool stillFestive = applied != null && _skinOf(applied) == current;
    await _memory.markApplied(
      offer.season,
      stillFestive ? (_memory.skinBefore ?? current) : current,
    );
    await _skins.setSkin(offer.skin);
    _offer();
  }

  /// «Не сейчас» — до следующего сезона.
  Future<void> dismiss() async {
    final FestiveState offer = state;
    if (offer is! FestiveOffer) return;
    await _memory.dismiss(offer.season);
    if (!isClosed) emit(const FestiveQuiet());
  }

  Future<void> _restoreAfterWindow() async {
    final String? applied = _memory.appliedSeason;
    if (applied == null || festiveSeasonOn(_clock())?.key == applied) return;
    final AppSkin? before = _memory.skinBefore;
    final bool untouched = _skinOf(applied) == _skins.state;
    await _memory.clearApplied();
    if (untouched) await _skins.setSkin(before ?? AppSkin.fallback);
  }

  void _offer() {
    if (isClosed) return;
    final FestiveSeason? season = festiveSeasonOn(_clock());
    final bool show =
        season != null &&
        _skins.state != season.skin &&
        _memory.appliedSeason != season.key &&
        !_memory.isDismissed(season.key);
    emit(
      show
          ? FestiveOffer(skin: season.skin, season: season.key)
          : const FestiveQuiet(),
    );
  }

  /// Стиль сезона по ключу «janaJyl-2026».
  static AppSkin _skinOf(String season) =>
      AppSkin.fromName(season.split('-').first);

  @override
  Future<void> close() async {
    await _skinChanges.cancel();
    return super.close();
  }
}
