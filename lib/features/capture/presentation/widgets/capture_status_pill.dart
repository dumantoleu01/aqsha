import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/capture_freshness.dart';
import 'capture_labels.dart';

/// Плашка «Автозапись работает · последняя N мин назад» над «Новыми оплатами».
class CaptureStatusPill extends StatelessWidget {
  const CaptureStatusPill({super.key, required this.lastCapturedAt});

  final DateTime? lastCapturedAt;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final CaptureFreshness f = CaptureFreshness.of(
      lastCapturedAt,
      now: DateTime.now(),
    );
    final bool live = f.health == CaptureHealth.recent;
    final String text = switch (f.health) {
      CaptureHealth.recent => l.npLiveRecent(formatAgo(l, f.ago!)),
      CaptureHealth.stale => l.npLiveStale(formatAgo(l, f.ago!)),
      CaptureHealth.never => l.npLiveNever,
    };
    final Color fg = live ? scheme.onPrimaryContainer : scheme.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: live ? scheme.primaryContainer : scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (live)
            _PulsingDot(color: fg)
          else
            Icon(Icons.info_outline, size: 14, color: fg),
          const SizedBox(width: 7),
          Flexible(
            child: Text(
              text,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Точка «вживую»: пульсирует, пока не включено «Уменьшить движение».
class _PulsingDot extends StatefulWidget {
  const _PulsingDot({required this.color});

  final Color color;

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  static const Duration _period = Duration(milliseconds: 1800);

  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: _period ~/ 2,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMotion.reduced(context)) {
      _pulse.stop();
      _pulse.value = 0;
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Animation<double> t = CurvedAnimation(
      parent: _pulse,
      curve: AppMotion.standard,
    );
    return FadeTransition(
      opacity: Tween<double>(begin: 1, end: 0.35).animate(t),
      child: ScaleTransition(
        scale: Tween<double>(begin: 1, end: 0.7).animate(t),
        child: Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: widget.color,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
