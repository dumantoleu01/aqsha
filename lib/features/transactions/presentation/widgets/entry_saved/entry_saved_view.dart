import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../../core/enums.dart';
import '../../../../../core/money/money.dart';
import '../../../../../core/scene/scene_kind.dart';
import '../../../../../core/scene/scene_layer.dart';
import '../../../../../core/theme/app_motion.dart';
import '../../../../../core/theme/skin_context.dart';
import '../../../../../core/theme/skin_tokens.dart';
import '../../../../../core/ui/celebration_rays.dart';
import '../../../../../core/ui/pop_object.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../domain/saved_entry.dart';
import 'saved_celebration.dart';

/// Показывает «Записано» поверх всего и ждёт, пока его закроют.
Future<void> showEntrySaved(BuildContext context, SavedEntry entry) =>
    showGeneralDialog<void>(
      context: context,
      barrierColor: Colors.transparent,
      transitionDuration: AppMotion.of(context, AppMotion.medium),
      pageBuilder: (BuildContext context, _, _) => EntrySavedView(entry: entry),
      transitionBuilder:
          (BuildContext context, Animation<double> a, _, Widget child) =>
              FadeTransition(opacity: a, child: child),
    );

/// «Записано» после новой операции в «живых» стилях: объёмный предмет
/// меняет состояние, за ним лучи, при смене вылетает конфетти; ниже —
/// «Записано» и «− 2 500 ₸ · Кофе». Тап — закрыть; сам закрывается через
/// 1,8 с.
class EntrySavedView extends StatefulWidget {
  const EntrySavedView({super.key, required this.entry});

  final SavedEntry entry;

  static const Duration stay = Duration(milliseconds: 1800);

  @override
  State<EntrySavedView> createState() => _EntrySavedViewState();
}

class _EntrySavedViewState extends State<EntrySavedView> {
  final SceneController _scene = SceneController();
  late final Timer _timer;
  bool _closing = false;

  /// Где центр предмета: чуть выше середины экрана.
  static const double _objectY = 0.38;

  @override
  void initState() {
    super.initState();
    _timer = Timer(EntrySavedView.stay, _close);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _close() {
    if (_closing || !mounted) return;
    _closing = true;
    _timer.cancel();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens t = context.skin;
    final SavedCelebration pick = savedCelebrationOf(t.skin, widget.entry.type);
    return Material(
      color: t.bg,
      child: Semantics(
        button: true,
        label: l.savedClose,
        onTap: _close,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _close,
          child: SceneLayer(
            // Снег и искры праздника продолжаются и здесь.
            kind: SceneKind.of(t.skin),
            controller: _scene,
            confettiColors: <Color>[
              t.accent,
              t.ornament,
              t.income,
              t.categoryColors[1],
            ],
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints c) =>
                  _layout(context, c.biggest, pick),
            ),
          ),
        ),
      ),
    );
  }

  Widget _layout(BuildContext context, Size size, SavedCelebration pick) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens t = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final Offset center = Offset(size.width / 2, size.height * _objectY);
    return Stack(
      children: <Widget>[
        Positioned.fromRect(
          rect: Rect.fromCircle(center: center, radius: 220),
          child: ExcludeSemantics(child: CelebrationRays(color: t.ornament)),
        ),
        Positioned.fromRect(
          rect: Rect.fromCircle(center: center, radius: 60),
          child: PopObject(
            from: pick.from,
            to: pick.to,
            onSwap: () => _scene.confetti(center),
          ),
        ),
        Positioned(
          left: 24,
          right: 24,
          top: center.dy + 92,
          child: Column(
            children: <Widget>[
              Text(
                l.savedTitle,
                style: t.heading(
                  text.headlineSmall!.copyWith(
                    color: t.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _subtitle(l, Localizations.localeOf(context).languageCode),
                textAlign: TextAlign.center,
                style: t.amount(
                  text.titleSmall!.copyWith(
                    color: t.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// «− 2 500 ₸ · Кофе»: заметка, иначе категория, у перевода — «Перевод».
  String _subtitle(AppLocalizations l, String lang) {
    final SavedEntry e = widget.entry;
    final String amount = switch (e.type) {
      EntryType.expense => Money(-e.amountMinor).formatSigned(),
      EntryType.income => Money(e.amountMinor).formatSigned(),
      EntryType.transfer => Money(e.amountMinor).format(),
    };
    final String? what =
        e.note ??
        e.category?.localizedName(lang) ??
        (e.type == EntryType.transfer ? l.entryTransfer : null);
    return what == null ? amount : '$amount · $what';
  }
}
