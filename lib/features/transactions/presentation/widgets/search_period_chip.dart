import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/transaction_filter.dart';
import '../cubit/transaction_search_cubit.dart';
import 'filter_chip_button.dart';

/// Чип «Период»: тап — выбор дней в календаре, «✕» — снова все месяцы.
/// Задан — «Период: 1–31 декабря».
class SearchPeriodChip extends StatelessWidget {
  const SearchPeriodChip({super.key, required this.filter});

  final TransactionFilter filter;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final TransactionSearchCubit cubit = context.read<TransactionSearchCubit>();
    final DateTimeRange? range = _range(filter);
    return FilterChipButton(
      label: range == null
          ? l.filterPeriod
          : l.filterValue(
              l.filterPeriod,
              dayRangeText(range.start, range.end, lang, today: DateTime.now()),
            ),
      active: range != null,
      onClear: cubit.clearPeriod,
      onTap: () async {
        final DateTimeRange? picked = await showDateRangePicker(
          context: context,
          firstDate: DateTime(2000),
          lastDate: DateTime(DateTime.now().year + 1, 12, 31),
          initialDateRange: range,
        );
        if (picked != null) cubit.setPeriod(picked.start, picked.end);
      },
    );
  }

  /// Дни фильтра включительно; границы нет — `null` (одна граница — с
  /// сегодняшним днём или 2000 годом на другом краю).
  static DateTimeRange? _range(TransactionFilter f) {
    if (!f.hasPeriod) return null;
    final DateTime? to = f.to;
    final DateTime last = to == null
        ? DateUtils.dateOnly(DateTime.now())
        : DateTime(to.year, to.month, to.day - 1);
    final DateTime first = f.from ?? DateTime(2000);
    return DateTimeRange(
      start: first,
      end: last.isBefore(first) ? first : last,
    );
  }
}
