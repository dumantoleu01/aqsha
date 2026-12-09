import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../domain/account.dart';
import '../account_type_icon.dart';

/// Выбор счёта в bottom sheet: значок типа, имя и баланс. `null` — закрыли
/// без выбора.
Future<int?> showAccountPicker(
  BuildContext context, {
  required String title,
  required List<Account> accounts,
  int? selectedId,
}) => showModalBottomSheet<int>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (BuildContext ctx) =>
      _AccountPicker(title: title, accounts: accounts, selectedId: selectedId),
);

class _AccountPicker extends StatelessWidget {
  const _AccountPicker({
    required this.title,
    required this.accounts,
    required this.selectedId,
  });

  final String title;
  final List<Account> accounts;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.7,
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.only(bottom: 12),
                children: <Widget>[
                  for (final Account a in accounts)
                    ListTile(
                      leading: Icon(accountTypeIcon(a.type)),
                      title: Text(a.name),
                      subtitle: switch (a.digitsLabel) {
                        final String digits => Text(digits),
                        null => null,
                      },
                      selected: a.id == selectedId,
                      trailing: Text(
                        a.balance.format(),
                        style: context.skin.amount(
                          Theme.of(context).textTheme.bodyMedium!,
                        ),
                      ),
                      onTap: () => Navigator.of(context).pop(a.id),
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
