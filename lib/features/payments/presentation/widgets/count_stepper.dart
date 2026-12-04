import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// «− 12 +» — число платежей. Кнопки гаснут на границах [min]…[max].
class CountStepper extends StatelessWidget {
  const CountStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 360,
    this.label,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;

  /// Вместо числа — подпись («6 из 12»).
  final String? label;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: skin.surface2,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _button(Icons.remove_rounded, value > min ? value - 1 : null, skin),
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 28),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label ?? '$value',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: skin.amount(
                    Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: skin.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
          _button(Icons.add_rounded, value < max ? value + 1 : null, skin),
        ],
      ),
    );
  }

  Widget _button(IconData icon, int? next, SkinTokens skin) => IconButton(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints.tightFor(width: 32, height: 32),
    style: const ButtonStyle(tapTargetSize: MaterialTapTargetSize.shrinkWrap),
    iconSize: 18,
    color: skin.accent,
    onPressed: next == null ? null : () => onChanged(next),
    icon: Icon(icon),
  );
}
