/// Мелочи XML для кодека xlsx: экранирование при записи, имена и атрибуты
/// без префиксов при чтении.
library;

import 'package:xml/xml.dart';
import 'package:xml/xml_events.dart';

/// Символы, запрещённые в XML 1.0: управляющие (кроме табуляции и
/// переносов) и U+FFFE, U+FFFF.
final RegExp _forbidden = RegExp(
  '[\u0000-\u0008\u000B\u000C\u000E-\u001F\uFFFE\uFFFF]',
);

/// Текст для содержимого элемента.
String xmlText(String value) =>
    defaultEntityMapping.encodeText(value.replaceAll(_forbidden, ''));

/// Текст для значения атрибута в двойных кавычках.
String xmlAttribute(String value) => defaultEntityMapping.encodeAttributeValue(
  value.replaceAll(_forbidden, ''),
  XmlAttributeType.DOUBLE_QUOTE,
);

/// Имя без префикса пространства имён: `x:row` → `row`.
String xmlLocal(String name) {
  final int colon = name.indexOf(':');
  return colon < 0 ? name : name.substring(colon + 1);
}

/// Значение атрибута [name] без учёта префикса (`r:id` → `id`);
/// объявления `xmlns` не считаются. Нет — `null`.
String? xmlAttr(XmlStartElementEvent e, String name) {
  for (final XmlEventAttribute a in e.attributes) {
    if (a.name.startsWith('xmlns')) continue;
    if (xmlLocal(a.name) == name) return a.value;
  }
  return null;
}

/// События документа [text]; BOM в начале убирается.
Iterable<XmlEvent> xmlEvents(String text) =>
    parseEvents(text.startsWith('﻿') ? text.substring(1) : text);
