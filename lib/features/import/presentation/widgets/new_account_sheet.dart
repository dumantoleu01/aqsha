import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/card_target.dart';
import '../../domain/new_account_check.dart';

/// «Изменить» у нового счёта карты: название и последние 4 цифры. [taken] —
/// цифры, которые уже у других счетов (→ чьи). `null` — закрыли без правки.
Future<PlannedStatementAccount?> showNewAccountSheet(
  BuildContext context, {
  required PlannedStatementAccount account,
  required Map<String, String> taken,
}) => showModalBottomSheet<PlannedStatementAccount>(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  builder: (_) => _NewAccountSheet(account: account, taken: taken),
);

class _NewAccountSheet extends StatefulWidget {
  const _NewAccountSheet({required this.account, required this.taken});

  final PlannedStatementAccount account;
  final Map<String, String> taken;

  @override
  State<_NewAccountSheet> createState() => _NewAccountSheetState();
}

class _NewAccountSheetState extends State<_NewAccountSheet> {
  late final TextEditingController _name = TextEditingController(
    text: widget.account.name,
  );
  late final TextEditingController _digits = TextEditingController(
    text: widget.account.lastDigits ?? '',
  );

  /// Ошибка последней попытки сохранить — только для показа.
  NewAccountIssue? _issue;

  @override
  void dispose() {
    _name.dispose();
    _digits.dispose();
    super.dispose();
  }

  void _save() {
    final NewAccountIssue? issue = checkNewAccount(
      _name.text,
      _digits.text,
      widget.taken,
    );
    if (issue != null) return setState(() => _issue = issue);
    Navigator.of(context).pop(
      editNewAccount(widget.account, name: _name.text, digits: _digits.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          0,
          16,
          16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(l.accNew, style: text.titleMedium),
            const SizedBox(height: 4),
            Text(
              l.impNewAccountHint,
              style: text.bodySmall?.copyWith(color: context.skin.muted),
            ),
            const SizedBox(height: 16),
            TextField(
              key: const ValueKey<String>('new-account-name'),
              controller: _name,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.accName,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey<String>('new-account-digits'),
              controller: _digits,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(4),
              ],
              decoration: InputDecoration(
                labelText: l.accDigits,
                hintText: l.accDigitsHint,
                border: const OutlineInputBorder(),
              ),
            ),
            if (_issue case final NewAccountIssue issue)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  _message(l, issue),
                  style: text.bodySmall?.copyWith(color: context.skin.error),
                ),
              ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.check),
              label: Text(l.save),
            ),
          ],
        ),
      ),
    );
  }

  String _message(AppLocalizations l, NewAccountIssue issue) =>
      switch (issue.problem) {
        NewAccountProblem.nameMissing => l.accEnterName,
        NewAccountProblem.digitsShort => l.accDigitsShort,
        NewAccountProblem.digitsTaken => l.accDigitsTaken(issue.owner ?? ''),
      };
}
