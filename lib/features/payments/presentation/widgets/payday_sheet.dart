import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../l10n/app_localizations.dart';
import 'number_grid.dart';

/// Выбор в шторке «День зарплаты»: свой [day] или `null` — угадывать.
typedef PaydayChoice = ({int? day});

/// «Угадывать по доходам» или число 1…31; [current] — свой день, если
/// задан. `null` — закрыли без выбора.
Future<PaydayChoice?> showPaydaySheet(
  BuildContext context, {
  required int? current,
}) {
  final AppLocalizations l = AppLocalizations.of(context);
  return showModalBottomSheet<PaydayChoice>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (BuildContext ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(l.setPayday, style: Theme.of(ctx).textTheme.titleMedium),
            const SizedBox(height: 4),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                current == null
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                color: ctx.skin.accent,
              ),
              title: Text(l.paydayAuto),
              subtitle: Text(l.paydayAutoHint),
              onTap: () => Navigator.of(ctx).pop((day: null)),
            ),
            const SizedBox(height: 8),
            NumberGrid(
              count: 31,
              selected: current ?? 0,
              onSelected: (int d) => Navigator.of(ctx).pop((day: d)),
            ),
          ],
        ),
      ),
    ),
  );
}
