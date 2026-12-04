import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// Сетка выбора 1…[count]: числа месяца, дни недели или месяцы
/// ([labels] — подписи вместо чисел). Выбранное — заливкой акцента.
class NumberGrid extends StatelessWidget {
  const NumberGrid({
    super.key,
    required this.count,
    required this.selected,
    required this.onSelected,
    this.labels,
    this.columns = 7,
  });

  final int count;
  final int selected;
  final ValueChanged<int> onSelected;
  final List<String>? labels;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: columns,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      childAspectRatio: columns == 7 ? 1.1 : 2.2,
      children: <Widget>[
        for (int n = 1; n <= count; n++)
          _Cell(
            label: labels?[n - 1] ?? '$n',
            selected: n == selected,
            onTap: () => onSelected(n),
          ),
      ],
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return Material(
      color: selected ? skin.accent : skin.surface2,
      borderRadius: BorderRadius.circular(skin.controlRadius.clamp(6, 12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(skin.controlRadius.clamp(6, 12)),
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            style: skin.amount(
              Theme.of(context).textTheme.labelLarge!.copyWith(
                color: selected ? skin.onAccent : skin.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
