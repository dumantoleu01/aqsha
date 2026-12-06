import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/celebration_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/festive_cubit.dart';
import '../cubit/festive_state.dart';

/// Баннер на главной в дни праздника: «Включить» праздничный стиль или
/// «Не сейчас». Нарисован в теме самого праздничного стиля — сразу видно,
/// что включится. Без [FestiveCubit] в дереве или без предложения — пусто.
class FestiveBanner extends StatelessWidget {
  const FestiveBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final FestiveCubit? cubit = context.watch<FestiveCubit?>();
    final FestiveState? state = cubit?.state;
    if (cubit == null || state is! FestiveOffer) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Theme(
        data: AppTheme.of(state.skin, Theme.of(context).brightness),
        child: _BannerCard(
          skin: state.skin,
          onAccept: cubit.accept,
          onDismiss: cubit.dismiss,
        ),
      ),
    );
  }
}

class _BannerCard extends StatelessWidget {
  const _BannerCard({
    required this.skin,
    required this.onAccept,
    required this.onDismiss,
  });

  final AppSkin skin;
  final VoidCallback onAccept;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens t = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final bool newYear = skin == AppSkin.janaJyl;
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(t.cardRadius),
        side: BorderSide(color: t.ornament.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _Mark(newYear: newYear),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    newYear ? l.festiveJanaJylTitle : l.festiveTauelsizdikTitle,
                    style: text.titleMedium?.copyWith(
                      color: t.ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    newYear ? l.festiveJanaJylBody : l.festiveTauelsizdikBody,
                    style: text.bodySmall?.copyWith(color: t.muted),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 4,
                    children: <Widget>[
                      FilledButton(
                        onPressed: onAccept,
                        child: Text(l.festiveTurnOn),
                      ),
                      TextButton(
                        onPressed: onDismiss,
                        child: Text(l.festiveLater),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ёлка у Нового года, «35» в кольце украшения у Дня Независимости.
class _Mark extends StatelessWidget {
  const _Mark({required this.newYear});

  final bool newYear;

  @override
  Widget build(BuildContext context) {
    if (newYear) {
      return Image.asset(
        CelebrationImage.christmasTree.asset,
        width: 52,
        height: 52,
        excludeFromSemantics: true,
      );
    }
    final SkinTokens t = context.skin;
    return Container(
      width: 52,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: t.ornament, width: 2),
      ),
      child: Text(
        '35',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: t.accent,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
