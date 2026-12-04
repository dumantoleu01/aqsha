import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/transactions_cubit.dart';
import 'bulk_actions.dart';

/// Нижняя панель режима выбора: сменить категорию, счёт или удалить. Стоит
/// вместо нижней панели приложения — сама отступает от выреза снизу.
class SelectionActionBar extends StatelessWidget {
  const SelectionActionBar({
    super.key,
    required this.cubit,
    required this.count,
  });

  final TransactionsCubit cubit;
  final int count;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: skin.surface,
        border: Border(top: BorderSide(color: skin.line)),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          children: <Widget>[
            _Action(
              icon: Icons.sell_outlined,
              label: l.fieldCategory,
              color: skin.accent,
              onTap: () => changeCategoryOfSelected(context, cubit),
            ),
            _Action(
              icon: Icons.credit_card,
              label: l.fieldAccount,
              color: skin.accent,
              onTap: () => changeAccountOfSelected(context, cubit),
            ),
            _Action(
              icon: Icons.delete_outline,
              label: l.delete,
              color: skin.error,
              onTap: () => deleteSelected(context, cubit, count),
            ),
          ],
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 6),
        ),
        onPressed: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(icon, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
