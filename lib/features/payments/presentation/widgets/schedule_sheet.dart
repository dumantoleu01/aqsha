import 'package:flutter/material.dart';

import '../../../../core/enums.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/payment_schedule.dart';
import 'number_grid.dart';

/// «Когда платить»: каждый месяц (число), каждую неделю (день недели) или
/// каждый год (месяц и число). `null` — закрыли без выбора.
Future<PaymentSchedule?> showScheduleSheet(
  BuildContext context,
  PaymentSchedule current,
) => showModalBottomSheet<PaymentSchedule>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _ScheduleSheet(initial: current),
);

class _ScheduleSheet extends StatefulWidget {
  const _ScheduleSheet({required this.initial});

  final PaymentSchedule initial;

  @override
  State<_ScheduleSheet> createState() => _ScheduleSheetState();
}

/// Черновик расписания в шторке — чисто локальное состояние до «Готово».
class _ScheduleSheetState extends State<_ScheduleSheet> {
  late PaymentFrequency _frequency = widget.initial.frequency;
  late int _day = widget.initial.day;
  late int _month = widget.initial.month;

  void _setFrequency(PaymentFrequency f) => setState(() {
    _frequency = f;
    _day = f == PaymentFrequency.weekly
        ? _day.clamp(1, DateTime.daysPerWeek)
        : _day;
  });

  PaymentSchedule get _result =>
      PaymentSchedule(frequency: _frequency, day: _day, month: _month);

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SegmentedButton<PaymentFrequency>(
              showSelectedIcon: false,
              segments: <ButtonSegment<PaymentFrequency>>[
                ButtonSegment<PaymentFrequency>(
                  value: PaymentFrequency.monthly,
                  label: Text(l.payFrequencyMonthly, maxLines: 1),
                ),
                ButtonSegment<PaymentFrequency>(
                  value: PaymentFrequency.weekly,
                  label: Text(l.payFrequencyWeekly, maxLines: 1),
                ),
                ButtonSegment<PaymentFrequency>(
                  value: PaymentFrequency.yearly,
                  label: Text(l.payFrequencyYearly, maxLines: 1),
                ),
              ],
              selected: <PaymentFrequency>{_frequency},
              onSelectionChanged: (Set<PaymentFrequency> s) =>
                  _setFrequency(s.first),
            ),
            ..._pickers(l, lang),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(_result),
              child: Text(l.filterDone),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _pickers(AppLocalizations l, String lang) =>
      switch (_frequency) {
        PaymentFrequency.monthly => <Widget>[
          FormSectionLabel(l.payDayOfMonth),
          NumberGrid(
            count: 31,
            selected: _day,
            onSelected: (int d) => setState(() => _day = d),
          ),
        ],
        PaymentFrequency.weekly => <Widget>[
          FormSectionLabel(l.payWeekday),
          NumberGrid(
            count: DateTime.daysPerWeek,
            selected: _day,
            labels: shortWeekdays(lang, firstDayOfWeekIndex: 1),
            onSelected: (int d) => setState(() => _day = d),
          ),
        ],
        PaymentFrequency.yearly => <Widget>[
          FormSectionLabel(l.payDate),
          NumberGrid(
            count: 12,
            columns: 4,
            selected: _month,
            labels: <String>[
              for (int m = 1; m <= 12; m++)
                shortMonthName(DateTime(2000, m), lang),
            ],
            onSelected: (int m) => setState(() {
              _month = m;
              _day = _day.clamp(1, DateTime(2000, m + 1, 0).day);
            }),
          ),
          const SizedBox(height: 10),
          NumberGrid(
            // 2000 — високосный: у февраля 29 дней.
            count: DateTime(2000, _month + 1, 0).day,
            selected: _day,
            onSelected: (int d) => setState(() => _day = d),
          ),
        ],
      };
}
