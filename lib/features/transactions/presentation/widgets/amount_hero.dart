import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// Крупная сумма по центру (шрифт цифр стиля) и подпись под ней.
class AmountHero extends StatelessWidget {
  const AmountHero({
    super.key,
    required this.controller,
    required this.onChanged,
    this.autofocus = false,
    this.errorText,
    this.subtitle,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final bool autofocus;
  final String? errorText;

  /// Например, «MAGNUM · Apple Pay · записано автоматически».
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TextStyle big = skin.display(
      text.displaySmall!.copyWith(color: skin.ink, fontWeight: FontWeight.w700),
    );
    const InputBorder none = InputBorder.none;
    return Column(
      children: <Widget>[
        // Ширина по тексту — «₸» стоит сразу за числом, всё по центру.
        Center(
          child: IntrinsicWidth(
            child: TextField(
              controller: controller,
              autofocus: autofocus,
              onChanged: onChanged,
              textAlign: TextAlign.center,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: big,
              decoration: InputDecoration(
                filled: false,
                border: none,
                enabledBorder: none,
                focusedBorder: none,
                errorBorder: none,
                focusedErrorBorder: none,
                hintText: '0',
                hintStyle: big.copyWith(
                  color: skin.muted.withValues(alpha: 0.5),
                ),
                suffixText: ' ₸',
                suffixStyle: big.copyWith(color: skin.muted),
              ),
            ),
          ),
        ),
        if (errorText != null)
          Text(
            errorText!,
            textAlign: TextAlign.center,
            style: text.bodySmall?.copyWith(color: skin.error),
          ),
        if (subtitle != null)
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: text.bodySmall?.copyWith(color: skin.muted),
          ),
      ],
    );
  }
}
