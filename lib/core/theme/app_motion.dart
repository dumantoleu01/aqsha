import 'package:flutter/material.dart';

/// Токены движения (см. план этапа 6, «Дизайн и анимации»).
///
/// Длительности берутся через [of]: при «Уменьшить движение» они нулевые.
abstract final class AppMotion {
  /// Чипы, нажатия.
  static const Duration short = Duration(milliseconds: 150);

  /// Карточки, списки.
  static const Duration medium = Duration(milliseconds: 250);

  /// Галочка, успех.
  static const Duration long = Duration(milliseconds: 400);

  /// Прорисовка графиков, колец и заливок на дашборде.
  static const Duration draw = Duration(milliseconds: 1200);

  /// Шаг «лесенки» при появлении элементов списка.
  static const Duration stagger = Duration(milliseconds: 40);

  /// Всё, что появляется.
  static const Curve emphasized = Easing.emphasizedDecelerate;

  /// Смена состояния на месте.
  static const Curve standard = Easing.standard;

  /// Включено ли «Уменьшить движение» (iOS) / «Убрать анимацию» (Android).
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  /// [duration] или ноль, если пользователь просил убрать анимации.
  static Duration of(BuildContext context, Duration duration) =>
      reduced(context) ? Duration.zero : duration;
}
