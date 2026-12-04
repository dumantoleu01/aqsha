import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/period_range.dart';
import '../cubit/charts_cubit.dart';
import '../cubit/charts_state.dart';
import '../period_labels.dart';
import 'custom_range_picker.dart';

/// Вкладки периодов, листаются вбок: старые слева, текущий — справа
/// (видно сразу), выбранный подсвечен. У своего периода — он один, тап —
/// снова календарь.
class PeriodStrip extends StatelessWidget {
  const PeriodStrip({super.key, required this.state});

  final ChartsState state;

  /// Ключ вкладки периода — для тестов и «фотоаппарата».
  static Key keyOf(PeriodRange range) => ValueKey<PeriodRange>(range);

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final ChartsCubit cubit = context.read<ChartsCubit>();
    final List<PeriodRange> strip = state.strip;
    final Color bg = context.skin.bg;
    return SizedBox(
      height: 44,
      // Слева вкладки растворяются: видно, что дальше — ещё периоды.
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (Rect r) => LinearGradient(
          colors: <Color>[bg.withValues(alpha: 0), bg],
          stops: <double>[0, 36 / r.width],
        ).createShader(r),
        child: _list(context, l, lang, cubit, strip),
      ),
    );
  }

  Widget _list(
    BuildContext context,
    AppLocalizations l,
    String lang,
    ChartsCubit cubit,
    List<PeriodRange> strip,
  ) => ListView.separated(
    key: ValueKey<PeriodType>(state.periodType),
    scrollDirection: Axis.horizontal,
    reverse: true,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    itemCount: strip.length,
    separatorBuilder: (_, _) => const SizedBox(width: 4),
    itemBuilder: (BuildContext context, int i) {
      final PeriodRange range = strip[strip.length - 1 - i];
      final bool custom = range.type == PeriodType.custom;
      return _PeriodChip(
        key: keyOf(range),
        label: periodChipLabel(l, range, today: state.today, lang: lang),
        selected: range == state.selected,
        icon: custom ? Icons.edit_calendar_rounded : null,
        onTap: custom
            ? () => pickCustomRange(context, cubit, state)
            : () => cubit.select(range),
      );
    },
  );
}

/// Вкладка-«таблетка»: выбранная залита цветом текста (у «Pop» — акцентом).
class _PeriodChip extends StatelessWidget {
  const _PeriodChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final bool pop = skin.skin == AppSkin.pop;
    final Color fill = selected ? (pop ? skin.accent : skin.ink) : skin.bg;
    final Color ink = selected ? (pop ? skin.onAccent : skin.bg) : skin.muted;
    final IconData? icon = this.icon;
    return Center(
      child: Material(
        color: fill,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (icon != null) ...<Widget>[
                  Icon(icon, size: 15, color: ink),
                  const SizedBox(width: 5),
                ],
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
