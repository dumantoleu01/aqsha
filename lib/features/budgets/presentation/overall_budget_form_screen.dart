import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/money/money.dart';
import '../../../core/theme/skin_context.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/overall_budget_form_cubit.dart';
import 'cubit/overall_budget_form_state.dart';

/// Общий бюджет месяца: лимит в месяц на все расходы. «Сохранить» —
/// задать или поменять, «Убрать общий бюджет» — удалить.
class OverallBudgetFormScreen extends StatelessWidget {
  const OverallBudgetFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OverallBudgetFormCubit>(
      create: (_) => getIt<OverallBudgetFormCubit>()..load(),
      child: const _OverallBudgetForm(),
    );
  }
}

class _OverallBudgetForm extends StatefulWidget {
  const _OverallBudgetForm();

  @override
  State<_OverallBudgetForm> createState() => _OverallBudgetFormState();
}

class _OverallBudgetFormState extends State<_OverallBudgetForm> {
  final TextEditingController _limit = TextEditingController();

  @override
  void dispose() {
    _limit.dispose();
    super.dispose();
  }

  void _onState(BuildContext context, OverallBudgetFormState s) {
    if (s.saved) {
      context.pop();
      return;
    }
    final int? current = s.currentLimitMinor;
    if (current != null && _limit.text.isEmpty) {
      _limit.text = Money(current).inputText;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final OverallBudgetFormCubit cubit = context.read<OverallBudgetFormCubit>();
    return Scaffold(
      appBar: AppBar(title: Text(l.budOverallForm)),
      body: BlocConsumer<OverallBudgetFormCubit, OverallBudgetFormState>(
        listenWhen: (OverallBudgetFormState a, OverallBudgetFormState b) =>
            a.loaded != b.loaded || a.saved != b.saved,
        listener: _onState,
        builder: (BuildContext context, OverallBudgetFormState s) => ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            TextField(
              controller: _limit,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onSubmitted: cubit.save,
              decoration: InputDecoration(
                labelText: l.budOverallLimit,
                hintText: '300 000',
                errorText: s.invalid ? l.budEnterLimit : null,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.budOverallHint,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: context.skin.muted),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: s.saving ? null : () => cubit.save(_limit.text),
              child: Text(l.save),
            ),
            if (s.currentLimitMinor != null) ...<Widget>[
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: s.saving ? null : cubit.remove,
                style: TextButton.styleFrom(
                  foregroundColor: context.skin.error,
                ),
                icon: const Icon(Icons.delete_outline_rounded),
                label: Text(l.budOverallRemove),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
