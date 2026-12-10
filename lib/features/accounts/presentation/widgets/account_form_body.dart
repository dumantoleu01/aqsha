import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums.dart';
import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/archive_actions.dart';
import '../../../../core/ui/enum_labels.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/account.dart';
import '../cubit/account_form_cubit.dart';
import '../cubit/account_form_state.dart';
import 'account_delete_button.dart';

/// Форма счёта: баланс сейчас (у правки), тип, название, начальный остаток;
/// «Сохранить», «В архив» или «Восстановить», «Удалить счёт».
class AccountFormBody extends StatefulWidget {
  const AccountFormBody({super.key, required this.initial});

  final AccountFormReady initial;

  @override
  State<AccountFormBody> createState() => _AccountFormBodyState();
}

class _AccountFormBodyState extends State<AccountFormBody> {
  late final TextEditingController _name = TextEditingController(
    text: widget.initial.original?.name ?? '',
  );
  late final TextEditingController _balance = TextEditingController(
    text: switch (widget.initial.original?.initialBalanceMinor) {
      null || 0 => '',
      final int minor => Money(minor).inputText,
    },
  );
  late final TextEditingController _digits = TextEditingController(
    text: widget.initial.original?.lastDigits ?? '',
  );

  @override
  void dispose() {
    _name.dispose();
    _balance.dispose();
    _digits.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final AccountFormCubit cubit = context.read<AccountFormCubit>();
    final AccountFormReady state = context.select(
      (AccountFormCubit c) => c.state is AccountFormReady
          ? c.state as AccountFormReady
          : widget.initial,
    );
    final Account? original = state.original;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: <Widget>[
        if (original != null) _BalanceCard(account: original),
        FormSectionLabel(l.accType),
        SegmentedButton<AccountType>(
          showSelectedIcon: false,
          segments: <ButtonSegment<AccountType>>[
            for (final AccountType t in AccountType.values)
              ButtonSegment<AccountType>(
                value: t,
                label: Text(accountTypeLabel(l, t), maxLines: 1),
              ),
          ],
          selected: <AccountType>{state.type},
          onSelectionChanged: (Set<AccountType> s) => cubit.setType(s.first),
        ),
        const SizedBox(height: 10),
        FormRowsCard(
          rows: <Widget>[
            FormRow(
              label: l.accName,
              child: InlineTextField(controller: _name, hint: l.accNameHint),
            ),
            FormRow(
              label: l.accDigits,
              child: InlineTextField(
                controller: _digits,
                hint: l.accDigitsHint,
                digits: 4,
              ),
            ),
            FormRow(
              label: l.accInitialBalance,
              child: InlineTextField(
                controller: _balance,
                hint: '0',
                number: true,
              ),
            ),
          ],
        ),
        if (state.nameMissing) _FormError(l.accEnterName),
        if (state.digitsProblem case final AccountDigitsProblem p)
          _FormError(switch (p) {
            AccountDigitsProblem.short => l.accDigitsShort,
            AccountDigitsProblem.taken => l.accDigitsTaken(
              state.digitsOwner ?? '',
            ),
          }),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: state.saving
              ? null
              : () => cubit.save(
                  name: _name.text,
                  balanceText: _balance.text,
                  digitsText: _digits.text,
                ),
          icon: const Icon(Icons.check),
          label: Text(l.save),
        ),
        if (original != null) ...<Widget>[
          const SizedBox(height: 10),
          ArchiveActions(
            isArchived: original.isArchived,
            archiveHint: l.accArchiveHint,
            archivedNote: l.accArchived,
            onArchive: cubit.archive,
            onRestore: cubit.restore,
          ),
          const SizedBox(height: 24),
          AccountDeleteButton(account: original),
        ],
      ],
    );
  }
}

/// Ошибка под полями формы.
class _FormError extends StatelessWidget {
  const _FormError(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: Text(text, style: TextStyle(color: context.skin.error)),
  );
}

/// «Баланс сейчас» крупно, шрифтом цифр стиля.
class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.account});

  final Account account;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              l.accBalanceNow,
              style: text.bodySmall?.copyWith(color: skin.muted),
            ),
            const SizedBox(height: 4),
            Text(
              account.balance.format(),
              style: skin.display(
                text.headlineMedium!.copyWith(
                  color: account.balance.isNegative ? skin.error : skin.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
