import 'package:equatable/equatable.dart';

import '../../../../core/theme/app_skin.dart';

sealed class FestiveState extends Equatable {
  const FestiveState();
}

/// Предлагать нечего.
final class FestiveQuiet extends FestiveState {
  const FestiveQuiet();

  @override
  List<Object?> get props => const <Object?>[];
}

/// Баннер на главной: включить праздничный [skin] сезона [season].
final class FestiveOffer extends FestiveState {
  const FestiveOffer({required this.skin, required this.season});

  final AppSkin skin;
  final String season;

  @override
  List<Object?> get props => <Object?>[skin, season];
}
