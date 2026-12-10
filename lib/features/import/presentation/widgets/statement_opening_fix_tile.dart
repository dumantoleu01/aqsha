import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/money/money.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/opening_fix.dart';

/// «☑ Начальный остаток: 0 ₸ → 1 547,99 ₸ / чтобы на 30 ноября было как в
/// банке: 1 547,99 ₸» — под выбором счёта карты.
class StatementOpeningFixTile extends StatelessWidget {
  const StatementOpeningFixTile({
    super.key,
    required this.fix,
    required this.onChanged,
  });

  final OpeningFix fix;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String locale = Localizations.localeOf(context).toLanguageTag();
    return CheckboxListTile(
      value: fix.apply,
      onChanged: (bool? v) => onChanged(v ?? false),
      dense: true,
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
      visualDensity: VisualDensity.compact,
      title: Text(
        l.impOpeningFix(
          Money(fix.fromMinor).format(),
          Money(fix.toMinor).format(),
        ),
      ),
      subtitle: Text(
        l.impOpeningFixHint(
          DateFormat.MMMMd(locale).format(fix.date),
          Money(fix.bankMinor).format(),
        ),
      ),
    );
  }
}
