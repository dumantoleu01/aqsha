import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/share_bar.dart';
import '../../../../l10n/app_localizations.dart';

/// Прогресс рассрочки: черточки по числу платежей (оплаченные — цветом
/// [color]) и «6 из 12». Платежей больше 24 — сплошная полоса.
class InstallmentPins extends StatelessWidget {
  const InstallmentPins({
    super.key,
    required this.paid,
    required this.total,
    required this.color,
  });

  final int paid;
  final int total;
  final Color color;

  static const int _maxPins = 24;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return Row(
      children: <Widget>[
        Expanded(
          child: total > _maxPins
              ? ShareBar(share: paid / total, color: color, thickness: 4)
              : Row(
                  spacing: 2,
                  children: <Widget>[
                    for (int i = 0; i < total; i++)
                      Expanded(
                        child: Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: i < paid ? color : skin.surface2,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                  ],
                ),
        ),
        const SizedBox(width: 8),
        Text(
          AppLocalizations.of(context).payProgress(paid, total),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: skin.muted,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
