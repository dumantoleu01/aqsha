import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/account.dart';
import '../../domain/account_usage.dart';
import '../cubit/account_form_cubit.dart';

/// «Удалить счёт» внизу правки: окно с тем, что удалится, и подтверждение.
/// Единственный активный счёт не удаляется — окно об этом.
class AccountDeleteButton extends StatelessWidget {
  const AccountDeleteButton({super.key, required this.account});

  final Account account;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final Color error = context.skin.error;
    return TextButton.icon(
      style: TextButton.styleFrom(
        foregroundColor: error,
        backgroundColor: error.withValues(alpha: 0.12),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.skin.controlRadius),
        ),
      ),
      onPressed: () => _delete(context),
      icon: const Icon(Icons.delete_outline),
      label: Text(l.accDelete),
    );
  }

  Future<void> _delete(BuildContext context) async {
    final AccountFormCubit cubit = context.read<AccountFormCubit>();
    final AccountRemoval? removal = await cubit.removal();
    if (removal == null || !context.mounted) return;
    final Account? heir = removal.heir;
    if (heir == null) return _onlyAccount(context);
    if (await _confirm(context, removal.usage, heir)) {
      await cubit.delete(heirId: heir.id);
    }
  }

  Future<void> _onlyAccount(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return showDialog<void>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        content: Text(l.accDeleteLast),
        actions: <Widget>[
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.ok)),
        ],
      ),
    );
  }

  Future<bool> _confirm(
    BuildContext context,
    AccountUsage usage,
    Account heir,
  ) async {
    final AppLocalizations l = AppLocalizations.of(context);
    final List<String> lines = <String>[
      if (usage.entries > 0)
        l.accDeleteEntries(usage.entries)
      else
        l.accDeleteNoEntries,
      if (usage.transfers > 0) l.accDeleteTransfers(usage.transfers),
      if (usage.payments > 0) l.accDeletePayments(usage.payments, heir.name),
      l.accDeleteWarning,
    ];
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        title: Text(l.accDeleteTitle(account.name)),
        content: Text(lines.join('\n\n')),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: ctx.skin.error,
              foregroundColor: ctx.skin.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    return ok ?? false;
  }
}
