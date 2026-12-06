import 'package:equatable/equatable.dart';

/// Книга Excel в памяти: листы по порядку. Её пишет `encodeXlsx` и
/// возвращает `decodeXlsx`.
class XlsxBook {
  const XlsxBook(this.sheets);

  final List<XlsxSheet> sheets;

  /// Лист по имени без учёта регистра; нет — `null`.
  XlsxSheet? sheet(String name) {
    final String key = name.trim().toLowerCase();
    for (final XlsxSheet s in sheets) {
      if (s.name.trim().toLowerCase() == key) return s;
    }
    return null;
  }
}

/// Лист: строки ячеек (`null` — пустая ячейка) и оформление для записи.
///
/// При чтении пустые строки пропускаются, оформление не читается
/// ([header] — `false`, [columnWidths] и [lists] пустые).
class XlsxSheet {
  const XlsxSheet({
    required this.name,
    required this.rows,
    this.hidden = false,
    this.header = false,
    this.columnWidths = const <double>[],
    this.lists = const <XlsxList>[],
  });

  final String name;
  final List<List<XlsxCell?>> rows;

  /// Скрытый лист (служебный).
  final bool hidden;

  /// Первая строка — шапка: жирная, закреплена, с автофильтром.
  final bool header;

  /// Ширина колонок в символах; пусто — по содержимому.
  final List<double> columnWidths;

  /// Выпадающие списки в колонках (со второй строки).
  final List<XlsxList> lists;
}

/// Выпадающий список [values] в колонке [column] (с нуля) со второй
/// строки до конца листа.
class XlsxList {
  const XlsxList(this.column, this.values);

  final int column;
  final List<String> values;
}

/// Значение ячейки.
sealed class XlsxCell extends Equatable {
  const XlsxCell();
}

/// Текст: остаётся текстом и в Excel (`=1+1` не станет формулой).
final class XlsxText extends XlsxCell {
  const XlsxText(this.value);

  final String value;

  @override
  List<Object?> get props => <Object?>[value];
}

/// Число; [money] — формат `#,##0.00` (Excel покажет «2 500,50»).
final class XlsxNumber extends XlsxCell {
  const XlsxNumber(this.value, {this.money = false});

  final num value;
  final bool money;

  @override
  List<Object?> get props => <Object?>[value];
}

/// Дата; время пишется, если оно не полночь. Без часового пояса.
final class XlsxDate extends XlsxCell {
  const XlsxDate(this.value);

  final DateTime value;

  bool get hasTime => value.hour != 0 || value.minute != 0 || value.second != 0;

  @override
  List<Object?> get props => <Object?>[value];
}

/// Время дня без даты.
final class XlsxTime extends XlsxCell {
  const XlsxTime(this.hour, this.minute, [this.second = 0]);

  final int hour;
  final int minute;
  final int second;

  @override
  List<Object?> get props => <Object?>[hour, minute, second];
}

/// Да или нет.
final class XlsxBool extends XlsxCell {
  const XlsxBool(this.value);

  final bool value;

  @override
  List<Object?> get props => <Object?>[value];
}
