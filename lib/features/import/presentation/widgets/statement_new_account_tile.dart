import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/card_target.dart';

/// «➕ Новый счёт — создастся при импорте / Freedom ••1707 · ••1707
/// [Изменить]» — под выбором счёта карты, если её строки пойдут в новый счёт.
class StatementNewAccountTile extends StatelessWidget {
  const StatementNewAccountTile({
    super.key,
    required this.account,
    required this.onEdit,
  });

  final PlannedStatementAccount account;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final Color ink = context.skin.onAccentContainer;
    final String digits = switch (account.lastDigits) {
      final String d => '••$d',
      null => l.impNoDigits,
    };
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
      decoration: BoxDecoration(
        color: context.skin.accentContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: <Widget>[
          Icon(Icons.add_card, size: 20, color: ink),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l.impNewAccount,
                  style: text.labelMedium?.copyWith(color: ink),
                ),
                Text(
                  '${account.name} · $digits',
                  style: text.bodyMedium?.copyWith(
                    color: ink,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          TextButton(onPressed: onEdit, child: Text(l.impEditAccount)),
        ],
      ),
    );
  }
}
