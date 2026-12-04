import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums.dart';
import '../../../../core/ui/enum_labels.dart';
import '../../../../core/ui/multi_select_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/presentation/account_type_icon.dart';
import '../../../categories/domain/category.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../domain/transaction_filter.dart';
import '../cubit/transaction_search_cubit.dart';
import '../cubit/transaction_search_state.dart';
import 'filter_chip_button.dart';
import 'search_period_chip.dart';

/// Чипы фильтров поиска: Счёт · Категория · Тип · Источник · Период. Тап
/// — мультивыбор в шторке (у периода — календарь).
class SearchFilterChips extends StatelessWidget {
  const SearchFilterChips({super.key, required this.state});

  final TransactionSearchState state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final TransactionSearchCubit cubit = context.read<TransactionSearchCubit>();
    final TransactionFilter f = state.filter;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: <Widget>[
          _chip<int>(
            context,
            l.fieldAccount,
            f.accountIds,
            <MultiSelectOption<int>>[
              for (final Account a in state.accounts)
                MultiSelectOption<int>(
                  value: a.id,
                  label: a.name,
                  leading: Icon(accountTypeIcon(a.type)),
                ),
            ],
            cubit.setAccounts,
          ),
          _chip<int>(
            context,
            l.fieldCategory,
            f.categoryIds,
            <MultiSelectOption<int>>[
              for (final Category c in state.categories)
                MultiSelectOption<int>(
                  value: c.id,
                  label: c.localizedName(lang),
                  subtitle: entryTypeLabel(l, c.type),
                  leading: CategoryAvatar(
                    iconCodePoint: c.iconCodePoint,
                    colorValue: c.colorValue,
                    size: 32,
                  ),
                ),
            ],
            cubit.setCategories,
          ),
          _chip<EntryType>(
            context,
            l.filterType,
            f.types,
            <MultiSelectOption<EntryType>>[
              for (final EntryType t in <EntryType>[
                EntryType.expense,
                EntryType.income,
                EntryType.transfer,
              ])
                MultiSelectOption<EntryType>(
                  value: t,
                  label: entryTypeLabel(l, t),
                ),
            ],
            cubit.setTypes,
          ),
          _chip<TransactionSource>(
            context,
            l.filterSource,
            f.sources,
            <MultiSelectOption<TransactionSource>>[
              for (final TransactionSource s in _sources)
                MultiSelectOption<TransactionSource>(
                  value: s,
                  label: sourceLabel(l, s),
                ),
            ],
            cubit.setSources,
          ),
          SearchPeriodChip(filter: f),
        ],
      ),
    );
  }

  static const List<TransactionSource> _sources = <TransactionSource>[
    TransactionSource.walletPay,
    TransactionSource.autoPush,
    TransactionSource.import,
    TransactionSource.manual,
  ];

  /// Чип фильтра [name]: выбрано одно — его имя, больше — число.
  Widget _chip<T>(
    BuildContext context,
    String name,
    Set<T> selected,
    List<MultiSelectOption<T>> options,
    ValueChanged<Set<T>> apply,
  ) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String? value = switch (selected.length) {
      0 => null,
      1 =>
        options
            .where((MultiSelectOption<T> o) => o.value == selected.first)
            .firstOrNull
            ?.label,
      _ => '${selected.length}',
    };
    return FilterChipButton(
      label: value == null ? name : l.filterValue(name, value),
      active: selected.isNotEmpty,
      onClear: () => apply(<T>{}),
      onTap: () async {
        final Set<T>? picked = await showMultiSelectSheet<T>(
          context,
          title: name,
          options: options,
          selected: selected,
        );
        if (picked != null) apply(picked);
      },
    );
  }
}

/// Источник записи для фильтра: «Apple Pay», «Пуш банка», «Выписка»,
/// «Вручную».
String sourceLabel(AppLocalizations l, TransactionSource source) =>
    switch (source) {
      TransactionSource.walletPay => l.srcApplePay,
      TransactionSource.autoPush => l.srcPush,
      TransactionSource.import => l.srcImport,
      TransactionSource.manual => l.srcManual,
    };
