import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/aqsha_logo.dart';

/// Заглушка поверх приложения в фоне: в переключателе приложений видно
/// знак Aqsha, а не суммы.
class PrivacyCover extends StatelessWidget {
  const PrivacyCover({super.key});

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return ColoredBox(
      color: skin.bg,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const AqshaLogo(),
            const SizedBox(height: 14),
            Text(
              'Aqsha',
              style: skin.heading(
                Theme.of(context).textTheme.headlineSmall!.copyWith(
                  color: skin.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
