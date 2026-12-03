import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../domain/capture_bank_source.dart';
import '../cubit/capture_sources_cubit.dart';
import '../cubit/capture_sources_state.dart';
import 'setup_step_parts.dart';

/// Шаг 4: какой счёт для какой карты и проверка тестовой оплатой.
/// Нужен [CaptureSourcesCubit] выше по дереву.
class SetupAccountsStep extends StatelessWidget {
  const SetupAccountsStep({super.key, required this.stepLabel});

  final String stepLabel;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SetupStepHeader(
          stepLabel: stepLabel,
          title: l.wzAccountsTitle,
          body: l.wzAccountsBody,
        ),
        const SizedBox(height: 16),
        BlocBuilder<CaptureSourcesCubit, CaptureSourcesState>(
          builder: (BuildContext context, CaptureSourcesState state) =>
              switch (state) {
                CaptureSourcesLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                CaptureSourcesLoaded(:final List<Account> accounts)
                    when accounts.isEmpty =>
                  SetupNote(
                    icon: Icons.account_balance_wallet_outlined,
                    child: Text(l.wzNoAccounts),
                  ),
                final CaptureSourcesLoaded loaded => Column(
                  children: <Widget>[
                    for (final CaptureBankSource bank
                        in CaptureBankSource.values)
                      _SourcePicker(bank: bank, state: loaded),
                  ],
                ),
              },
        ),
        const SizedBox(height: 20),
        SetupNote(
          icon: Icons.task_alt,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l.wzCheckTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(l.wzCheckBody),
            ],
          ),
        ),
      ],
    );
  }
}

class _SourcePicker extends StatelessWidget {
  const _SourcePicker({required this.bank, required this.state});

  final CaptureBankSource bank;
  final CaptureSourcesLoaded state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final int? current = state.assigned[bank];
    final bool known = state.accounts.any((Account a) => a.id == current);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<int?>(
        initialValue: known ? current : null,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: bank.label,
          prefixIcon: const Icon(Icons.credit_card),
        ),
        items: <DropdownMenuItem<int?>>[
          if (!known) DropdownMenuItem<int?>(child: Text(l.wzAccountAuto)),
          for (final Account a in state.accounts)
            DropdownMenuItem<int?>(value: a.id, child: Text(a.name)),
        ],
        onChanged: (int? id) {
          if (id != null) context.read<CaptureSourcesCubit>().assign(bank, id);
        },
      ),
    );
  }
}
