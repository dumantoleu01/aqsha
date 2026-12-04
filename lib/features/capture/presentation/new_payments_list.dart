import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/ui/staggered_entrance.dart';
import '../../../l10n/app_localizations.dart';
import '../../categories/domain/category.dart';
import '../../categories/presentation/widgets/category_picker_sheet.dart';
import '../../transactions/domain/transaction_list_item.dart';
import '../domain/quick_categories.dart';
import 'cubit/new_payments_cubit.dart';
import 'cubit/new_payments_state.dart';
import 'widgets/capture_status_pill.dart';
import 'widgets/payment_card.dart';
import 'widgets/payment_card_parts.dart';

/// «Новые оплаты»: статус автозаписи и карточки черновиков.
/// Нужен [NewPaymentsCubit] выше по дереву.
class NewPaymentsList extends StatelessWidget {
  const NewPaymentsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewPaymentsCubit, NewPaymentsState>(
      builder: (BuildContext context, NewPaymentsState state) =>
          switch (state) {
            NewPaymentsLoading() => const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            ),
            final NewPaymentsLoaded loaded => _Loaded(state: loaded),
          },
    );
  }
}

class _Loaded extends StatelessWidget {
  const _Loaded({required this.state});

  final NewPaymentsLoaded state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 8, 6, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l.npTitle,
                  style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                Text(
                  l.npWaiting(state.drafts.length),
                  style: text.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                CaptureStatusPill(lastCapturedAt: state.lastCapturedAt),
              ],
            ),
          ),
          if (state.drafts.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text(l.npEmpty, textAlign: TextAlign.center),
              ),
            ),
          for (int i = 0; i < state.drafts.length; i++)
            StaggeredEntrance(
              key: ValueKey<int>(state.drafts[i].id),
              index: i,
              child: _card(context, state.drafts[i]),
            ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, TransactionListItem draft) {
    final NewPaymentsCubit cubit = context.read<NewPaymentsCubit>();
    final String lang = Localizations.localeOf(context).languageCode;
    final List<Category> ofType = state.categories
        .where((Category c) => c.type == draft.type)
        .toList();
    final int? selectedId = state.selected[draft.id];
    final List<int> quick = quickCategoryIds(
      categories: ofType,
      usage: state.usage,
      suggestedId: draft.categoryId,
      selectedId: selectedId,
    );
    return PaymentCard(
      draft: draft,
      selectedId: selectedId,
      chips: <ChipCategory>[
        for (final int id in quick) _chip(ofType, id, lang),
      ],
      onSelect: (int id) => cubit.select(draft.id, id),
      onMore: () => _pickMore(context, draft, ofType, selectedId),
      onConfirm: () => _confirm(context, draft.id),
      onDiscard: () => cubit.discard(draft.id),
      onOpen: () => context.push('/settings/capture/payment/${draft.id}'),
    );
  }

  ChipCategory _chip(List<Category> categories, int id, String lang) {
    final Category c = categories.firstWhere((Category c) => c.id == id);
    return (
      id: c.id,
      name: c.localizedName(lang),
      iconCodePoint: c.iconCodePoint,
      colorValue: c.colorValue,
    );
  }

  Future<void> _pickMore(
    BuildContext context,
    TransactionListItem draft,
    List<Category> categories,
    int? selectedId,
  ) async {
    final NewPaymentsCubit cubit = context.read<NewPaymentsCubit>();
    final int? picked = await showCategoryPicker(
      context,
      title: AppLocalizations.of(context).npPickCategory,
      categories: categories,
      selectedId: selectedId ?? draft.categoryId,
    );
    if (picked != null) cubit.select(draft.id, picked);
  }

  /// Подтверждает и показывает «Записано в «…»» с «Отменить».
  Future<bool> _confirm(BuildContext context, int draftId) async {
    final NewPaymentsCubit cubit = context.read<NewPaymentsCubit>();
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final ConfirmedPayment? done = await cubit.confirm(draftId);
    if (done == null) return false;
    final String name =
        state.categories
            .where((Category c) => c.id == done.categoryId)
            .firstOrNull
            ?.localizedName(lang) ??
        '—';
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l.npRecordedIn(name)),
          action: SnackBarAction(
            label: l.npUndo,
            onPressed: () => cubit.undo(done),
          ),
        ),
      );
    return true;
  }
}
