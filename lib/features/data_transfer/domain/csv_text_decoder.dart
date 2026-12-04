import 'dart:convert';

/// В какой кодировке оказался файл.
enum CsvTextEncoding { utf8, windows1251, utf16 }

/// Текст файла и его кодировка.
class DecodedCsvText {
  const DecodedCsvText(this.text, this.encoding);

  final String text;
  final CsvTextEncoding encoding;
}

/// Байты CSV → текст. UTF-8 (с BOM и без), UTF-16 с BOM («Текст Юникод»
/// из Excel); не UTF-8 — Windows-1251: так сохраняет Excel на Windows в
/// ru-локали. Казахских букв (ә, ғ, қ…) в Windows-1251 нет — такие файлы
/// придут уже в UTF-8.
DecodedCsvText decodeCsvBytes(List<int> bytes) {
  if (_startsWith(bytes, const <int>[0xEF, 0xBB, 0xBF])) {
    return DecodedCsvText(
      utf8.decode(bytes.sublist(3), allowMalformed: true),
      CsvTextEncoding.utf8,
    );
  }
  if (_startsWith(bytes, const <int>[0xFF, 0xFE])) {
    return DecodedCsvText(_utf16(bytes, little: true), CsvTextEncoding.utf16);
  }
  if (_startsWith(bytes, const <int>[0xFE, 0xFF])) {
    return DecodedCsvText(_utf16(bytes, little: false), CsvTextEncoding.utf16);
  }
  try {
    return DecodedCsvText(utf8.decode(bytes), CsvTextEncoding.utf8);
  } on FormatException {
    return DecodedCsvText(_windows1251(bytes), CsvTextEncoding.windows1251);
  }
}

/// Текст CSV → байты UTF-8 с BOM: по BOM Excel узнаёт UTF-8 и не
/// показывает «кракозябры» вместо кириллицы.
List<int> csvBytesWithBom(String text) => <int>[
  0xEF,
  0xBB,
  0xBF,
  ...utf8.encode(text),
];

bool _startsWith(List<int> bytes, List<int> prefix) {
  if (bytes.length < prefix.length) return false;
  for (int i = 0; i < prefix.length; i++) {
    if (bytes[i] != prefix[i]) return false;
  }
  return true;
}

String _utf16(List<int> bytes, {required bool little}) {
  final List<int> units = <int>[];
  for (int i = 2; i + 1 < bytes.length; i += 2) {
    units.add(
      little ? bytes[i] | (bytes[i + 1] << 8) : (bytes[i] << 8) | bytes[i + 1],
    );
  }
  return String.fromCharCodes(units);
}

/// 0x00…0x7F — ASCII, 0xC0…0xFF — «А…я» подряд, между ними — таблица.
String _windows1251(List<int> bytes) => String.fromCharCodes(<int>[
  for (final int b in bytes)
    if (b < 0x80)
      b
    else if (b >= 0xC0)
      0x0410 + b - 0xC0
    else
      _cp1251High[b - 0x80],
]);

/// Windows-1251, байты 0x80…0xBF (0x98 в кодировке не занят).
const List<int> _cp1251High = <int>[
  0x0402, 0x0403, 0x201A, 0x0453, 0x201E, 0x2026, 0x2020, 0x2021, //
  0x20AC, 0x2030, 0x0409, 0x2039, 0x040A, 0x040C, 0x040B, 0x040F, //
  0x0452, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014, //
  0xFFFD, 0x2122, 0x0459, 0x203A, 0x045A, 0x045C, 0x045B, 0x045F, //
  0x00A0, 0x040E, 0x045E, 0x0408, 0x00A4, 0x0490, 0x00A6, 0x00A7, //
  0x0401, 0x00A9, 0x0404, 0x00AB, 0x00AC, 0x00AD, 0x00AE, 0x0407, //
  0x00B0, 0x00B1, 0x0406, 0x0456, 0x0491, 0x00B5, 0x00B6, 0x00B7, //
  0x0451, 0x2116, 0x0454, 0x00BB, 0x0458, 0x0405, 0x0455, 0x0457, //
];
