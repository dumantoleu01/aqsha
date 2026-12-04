import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/transactions_cubit.dart';
import '../cubit/transactions_state.dart';

/// Шапка режима выбора: «✕», «Выбрано: N» с суммой выбранного и «Все».
class SelectionAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SelectionAppBar({super.key, required this.state, required this.cubit});

  final TransactionsLoaded state;
  final TransactionsCubit cubit;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 8);

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return AppBar(
      toolbarHeight: kToolbarHeight + 8,
      leading: IconButton(
        icon: const Icon(Icons.close),
        tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
        onPressed: cubit.clearSelection,
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(l.txSelected(state.selected.length)),
          Text(
            l.txSelectedSum(Money(state.selectedNetMinor).formatSigned()),
            style: skin.amount(text.bodySmall!.copyWith(color: skin.muted)),
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(onPressed: cubit.selectAll, child: Text(l.txSelectAll)),
        const SizedBox(width: 4),
      ],
    );
  }
}
