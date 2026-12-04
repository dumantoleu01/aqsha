import 'package:flutter/material.dart';

import '../../../../core/enums.dart';
import '../../../../core/ui/enum_labels.dart';
import '../../../../l10n/app_localizations.dart';

/// Расход / Доход / Перевод.
class EntryTypeSwitch extends StatelessWidget {
  const EntryTypeSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final EntryType value;
  final ValueChanged<EntryType> onChanged;

  static const Map<EntryType, IconData> _icons = <EntryType, IconData>{
    EntryType.expense: Icons.south_west,
    EntryType.income: Icons.north_east,
    EntryType.transfer: Icons.swap_horiz,
  };

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return SegmentedButton<EntryType>(
      showSelectedIcon: false,
      segments: <ButtonSegment<EntryType>>[
        for (final EntryType t in <EntryType>[
          EntryType.expense,
          EntryType.income,
          EntryType.transfer,
        ])
          ButtonSegment<EntryType>(
            value: t,
            label: Text(entryTypeLabel(l, t), maxLines: 1),
            icon: Icon(_icons[t], size: 18),
          ),
      ],
      selected: <EntryType>{value},
      onSelectionChanged: (Set<EntryType> s) => onChanged(s.first),
    );
  }
}
