import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/enums.dart';
import '../../../l10n/app_localizations.dart';
import '../../categories/domain/category.dart';
import '../../categories/presentation/widgets/category_picker_sheet.dart';
import '../domain/merchant_display_name.dart';
import '../domain/merchant_rule.dart';
import 'cubit/merchant_rules_cubit.dart';
import 'cubit/merchant_rules_state.dart';
import 'widgets/merchant_rule_tile.dart';

/// «Мои места»: запомненные правила «место → категория».
class MerchantRulesScreen extends StatelessWidget {
  const MerchantRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<MerchantRulesCubit>(
      create: (_) => getIt<MerchantRulesCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(l.acPlaces),
              Text(
                l.acPlacesSubtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<MerchantRulesCubit, MerchantRulesState>(
          builder: (BuildContext context, MerchantRulesState state) =>
              switch (state) {
                MerchantRulesLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                final MerchantRulesLoaded loaded => _RulesList(state: loaded),
              },
        ),
      ),
    );
  }
}

class _RulesList extends StatelessWidget {
  const _RulesList({required this.state});

  final MerchantRulesLoaded state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final MerchantRulesCubit cubit = context.read<MerchantRulesCubit>();
    final bool nothing = state.rules.isEmpty;
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
      children: <Widget>[
        TextField(
          onChanged: cubit.search,
          decoration: InputDecoration(
            hintText: l.mpSearch,
            prefixIcon: const Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 8),
        if (nothing)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              state.query.isEmpty ? l.mpEmpty : l.mpNothingFound,
              textAlign: TextAlign.center,
            ),
          ),
        for (final MerchantRule rule in state.rules)
          _dismissible(context, rule),
      ],
    );
  }

  Widget _dismissible(BuildContext context, MerchantRule rule) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Dismissible(
      key: ValueKey<int>(rule.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.delete, color: scheme.onErrorContainer),
      ),
      confirmDismiss: (_) => _delete(context, rule),
      child: MerchantRuleTile(
        rule: rule,
        category: state.categories[rule.categoryId],
        isFresh: state.fresh.contains(rule.id),
        onTap: () => _changeCategory(context, rule),
      ),
    );
  }

  Future<bool> _delete(BuildContext context, MerchantRule rule) async {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    final String text = AppLocalizations.of(
      context,
    ).mpDeleted(merchantDisplayName(rule.key));
    await context.read<MerchantRulesCubit>().delete(rule.id);
    messenger.showSnackBar(SnackBar(content: Text(text)));
    return true;
  }

  Future<void> _changeCategory(BuildContext context, MerchantRule rule) async {
    final MerchantRulesCubit cubit = context.read<MerchantRulesCubit>();
    final EntryType type =
        state.categories[rule.categoryId]?.type ?? EntryType.expense;
    final int? picked = await showCategoryPicker(
      context,
      title: AppLocalizations.of(
        context,
      ).mpCategoryFor(merchantDisplayName(rule.key)),
      categories: state.categories.values
          .where((Category c) => c.type == type)
          .toList(),
      selectedId: rule.categoryId,
    );
    if (picked == null || picked == rule.categoryId) return;
    await cubit.changeCategory(rule.id, picked);
  }
}
