import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/ledger_day.dart';
import '../../domain/transaction_list_item.dart';
import '../cubit/transactions_cubit.dart';
import 'ledger_day_section.dart';
import 'select_circle.dart';
import 'transaction_tile.dart';

/// Лента «Классики»: заголовок дня и строки без карточек. В режиме выбора
/// тап по заголовку выбирает весь день.
class ClassicLedger extends StatelessWidget {
  const ClassicLedger({
    super.key,
    required this.days,
    required this.lang,
    required this.selected,
  });

  final List<LedgerDay> days;
  final String lang;
  final Set<int> selected;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final bool selecting = selected.isNotEmpty;
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: <Widget>[
        for (final LedgerDay day in days) ...<Widget>[
          _DayHeader(
            label: formatDayHeader(
              day.date,
              today: l.dayToday,
              yesterday: l.dayYesterday,
              locale: lang,
            ),
            onTap: selecting
                ? () => context.read<TransactionsCubit>().toggleDay(day.date)
                : null,
            allSelected: selecting ? day.isAllSelected(selected) : null,
          ),
          for (final TransactionListItem item in day.items)
            TransactionTile(
              item: item,
              lang: lang,
              selecting: selecting,
              selected: selected.contains(item.id),
            ),
        ],
      ],
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.label, this.onTap, this.allSelected});

  final String label;
  final VoidCallback? onTap;

  /// `null` — не режим выбора.
  final bool? allSelected;

  @override
  Widget build(BuildContext context) {
    final bool? all = allSelected;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Row(
          children: <Widget>[
            if (all != null) ...<Widget>[
              SelectCircle(selected: all, size: 18),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
