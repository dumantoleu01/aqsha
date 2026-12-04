import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/year_stats.dart';

/// Строка месяца в «Статистике»: «Дек · 450 000 · 186 400 · +263 600».
/// Пустой месяц — прочерки; текущий — акцентом. Тап — его «Операции».
class StatsMonthRow extends StatelessWidget {
  const StatsMonthRow({
    super.key,
    required this.stat,
    required this.current,
    required this.onTap,
  });

  final MonthStat stat;
  final bool current;
  final VoidCallback onTap;

  /// Ключ строки месяца — для тестов.
  static Key keyOf(CalendarMonth month) => ValueKey<String>('stats-$month');

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final String lang = Localizations.localeOf(context).languageCode;
    final int balance = stat.balanceMinor;
    return InkWell(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: skin.line)),
        ),
        child: _Cells(
          month: shortMonthName(stat.month.start, lang),
          monthColor: current ? skin.accent : skin.ink,
          values: stat.isEmpty
              ? const <String>['—', '—', '—']
              : <String>[
                  _tenge(stat.incomeMinor),
                  _tenge(stat.expenseMinor),
                  '${balance < 0 ? '−' : '+'}${_tenge(balance)}',
                ],
          colors: stat.isEmpty
              ? <Color>[skin.muted, skin.muted, skin.muted]
              : <Color>[
                  skin.income,
                  skin.ink,
                  balance < 0 ? skin.error : (current ? skin.accent : skin.ink),
                ],
        ),
      ),
    );
  }

  /// Целые тенге с пробелами, без «₸» (он в шапке не нужен — столбцы узкие).
  static String _tenge(int minor) =>
      NumberFormat.decimalPattern('ru').format((minor.abs() + 50) ~/ 100);
}

/// Шапка таблицы: «МЕС. · ДОХОД · РАСХОД · БАЛАНС».
class StatsHeaderRow extends StatelessWidget {
  const StatsHeaderRow({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final Color muted = context.skin.muted;
    return _Cells(
      month: l.statsMonthShort,
      monthColor: muted,
      values: <String>[l.dashIncome, l.dashExpense, l.txBalance],
      colors: <Color>[muted, muted, muted],
      header: true,
    );
  }
}

/// Четыре колонки: месяц слева, три суммы справа.
class _Cells extends StatelessWidget {
  const _Cells({
    required this.month,
    required this.monthColor,
    required this.values,
    required this.colors,
    this.header = false,
  });

  final String month;
  final Color monthColor;
  final List<String> values;
  final List<Color> colors;
  final bool header;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TextStyle base = header
        ? text.labelSmall!.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: 0.4,
          )
        : skin.amount(text.bodySmall!.copyWith(fontWeight: FontWeight.w600));
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: header ? 8 : 10),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 44,
            child: Text(
              header ? month.toUpperCase() : month,
              style: base.copyWith(
                color: monthColor,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          for (int i = 0; i < values.length; i++)
            Expanded(
              child: Text(
                header ? values[i].toUpperCase() : values[i],
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.fade,
                softWrap: false,
                style: base.copyWith(
                  color: colors[i],
                  fontWeight: i == values.length - 1 && !header
                      ? FontWeight.w800
                      : null,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
