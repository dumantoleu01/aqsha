import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/app_skin.dart';
import '../theme/skin_context.dart';
import '../theme/skin_tokens.dart';

/// Большая «+» по центру нижней панели: новая операция с любого экрана.
/// Цвет — акцент стиля, вокруг — кольцо цвета фона (как вырез в панели).
/// У «Pop» — скруглённый квадрат, у остальных — круг; у «Тәуелсіздік»
/// кольцо обведено золотом украшения.
class AddEntryButton extends StatelessWidget {
  const AddEntryButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  static const double _size = 52;
  static const double _ring = 5;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return Semantics(
      button: true,
      label: AppLocalizations.of(context).txNew,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          shape: _shape(skin, _ring),
          color: skin.bg,
          shadows: <BoxShadow>[
            if (skin.skin == AppSkin.tauelsizdik)
              BoxShadow(color: skin.ornament, spreadRadius: 1.5),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(_ring),
          child: DecoratedBox(
            decoration: ShapeDecoration(
              shape: _shape(skin, 0),
              shadows: <BoxShadow>[
                BoxShadow(
                  color: skin.accent.withValues(alpha: 0.45),
                  blurRadius: 22,
                  spreadRadius: -8,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Material(
              color: skin.accent,
              shape: _shape(skin, 0),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onPressed,
                child: SizedBox.square(
                  dimension: _size,
                  child: Icon(
                    Icons.add_rounded,
                    size: 30,
                    color: skin.onAccent,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Форма кнопки, расширенная на [grow] (для кольца).
  static ShapeBorder _shape(SkinTokens skin, double grow) =>
      skin.skin == AppSkin.pop
      ? RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(skin.controlRadius + 2 + grow),
        )
      : const CircleBorder();
}

/// Место «+»: по центру, наполовину над верхним краем нижней панели и
/// чуть ниже стандартного «docked» — как в макете.
class AddEntryButtonLocation extends StandardFabLocation
    with FabCenterOffsetX, FabDockedOffsetY {
  const AddEntryButtonLocation();

  static const double _lower = 8;

  @override
  double getOffsetY(
    ScaffoldPrelayoutGeometry scaffoldGeometry,
    double adjustment,
  ) => super.getOffsetY(scaffoldGeometry, adjustment) + _lower;
}
