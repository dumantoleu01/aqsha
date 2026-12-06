import 'dart:io';

import 'package:flutter/services.dart';

// Шрифты «фотоаппарата» (render_screens_test.dart).

/// Системные шрифты macOS и значки Material из Flutter SDK. Чего нет —
/// остаётся тестовый шрифт-«кубики». Возвращает загруженные семейства.
Future<List<String>> loadRenderFonts() async {
  const String sys = '/System/Library/Fonts';
  const String sup = '$sys/Supplemental';
  final Uint8List? neue = _bytes('$sys/HelveticaNeue.ttc');
  // Начертания HelveticaNeue.ttc: 0 — обычное, 7 — светлое, 10 — среднее,
  // 1 — жирное.
  final List<Uint8List> system = <Uint8List>[
    if (neue != null)
      for (final int face in <int>[0, 7, 10, 1]) _ttcFace(neue, face),
  ];
  final Uint8List? menlo = _bytes('$sys/Menlo.ttc');
  final String? icons = _sdkMaterialFonts();
  final Map<String, List<Uint8List>> families = <String, List<Uint8List>>{
    'CupertinoSystemText': system,
    'CupertinoSystemDisplay': system,
    'sans-serif': system,
    'MaterialIcons': <Uint8List>[?_bytes('$icons/MaterialIcons-Regular.otf')],
    'Georgia': <Uint8List>[
      ?_bytes('$sup/Georgia.ttf'),
      ?_bytes('$sup/Georgia Bold.ttf'),
    ],
    'serif': <Uint8List>[?_bytes('$sys/NewYork.ttf')],
    'Arial Rounded MT Bold': <Uint8List>[
      ?_bytes('$sup/Arial Rounded Bold.ttf'),
    ],
    // Шрифт «Қара» — из бандла приложения (assets/fonts).
    'Inter': <Uint8List>[
      for (final String w in <String>[
        'Regular',
        'Medium',
        'SemiBold',
        'Bold',
        'ExtraBold',
      ])
        ?_bytes('assets/fonts/Inter-$w.ttf'),
    ],
    // Имена колонок CSV при импорте. Menlo.ttc: 0 — обычное, 1 — жирное.
    'Menlo': <Uint8List>[
      if (menlo != null) ...<Uint8List>[_ttcFace(menlo, 0), _ttcFace(menlo, 1)],
    ],
  };
  final List<String> loaded = <String>[];
  for (final MapEntry<String, List<Uint8List>> f in families.entries) {
    if (f.value.isEmpty) continue;
    final FontLoader loader = FontLoader(f.key);
    for (final Uint8List font in f.value) {
      loader.addFont(Future<ByteData>.value(ByteData.sublistView(font)));
    }
    await loader.load();
    loaded.add(f.key);
  }
  return loaded;
}

Uint8List? _bytes(String path) {
  final File file = File(path);
  return file.existsSync() ? file.readAsBytesSync() : null;
}

/// `bin/cache/artifacts/material_fonts` Flutter SDK: flutter_tester лежит в
/// `bin/cache/artifacts/engine/<платформа>/`.
String? _sdkMaterialFonts() {
  Directory dir = File(Platform.resolvedExecutable).parent;
  for (int i = 0; i < 6; i++) {
    final Directory fonts = Directory('${dir.path}/material_fonts');
    if (fonts.existsSync()) return fonts.path;
    dir = dir.parent;
  }
  return null;
}

/// Одно начертание [index] из коллекции шрифтов TTC (`HelveticaNeue.ttc`)
/// как самостоятельный TTF: `FontLoader` берёт из TTC только первое.
///
/// Таблицы копируются как есть, меняются только их смещения.
Uint8List _ttcFace(Uint8List ttc, int index) {
  final ByteData src = ByteData.sublistView(ttc);
  final int face = src.getUint32(12 + 4 * index);
  final int numTables = src.getUint16(face + 4);
  final int dirSize = 12 + 16 * numTables;

  int size = dirSize;
  for (int i = 0; i < numTables; i++) {
    size += _padded(src.getUint32(face + 12 + 16 * i + 12));
  }
  final Uint8List out = Uint8List(size)
    ..setRange(0, 12, ttc, face); // sfntVersion, numTables, поиск
  final ByteData dst = ByteData.sublistView(out);

  int offset = dirSize;
  for (int i = 0; i < numTables; i++) {
    final int record = face + 12 + 16 * i;
    final int from = src.getUint32(record + 8);
    final int length = src.getUint32(record + 12);
    out.setRange(12 + 16 * i, 12 + 16 * i + 8, ttc, record); // тег, сумма
    dst
      ..setUint32(12 + 16 * i + 8, offset)
      ..setUint32(12 + 16 * i + 12, length);
    out.setRange(offset, offset + length, ttc, from);
    offset += _padded(length);
  }
  return out;
}

int _padded(int length) => (length + 3) & ~3;
