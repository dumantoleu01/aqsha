#!/usr/bin/env python3
"""Генератор иконок Aqsha без сторонних зависимостей.

Символ ₸ (тенге) на зелёном градиенте. Формы описаны как SDF скруглённых
прямоугольников — антиалиасинг аналитический, поэтому картинка чистая
на любом размере без supersampling.
"""
import math
import os
import struct
import sys
import zlib

# Палитра: зелёный seed приложения (#1B8E5A) в виде градиента.
C_TOP = (0x2A, 0xB5, 0x74)
C_BOT = (0x10, 0x6B, 0x45)
WHITE = (0xFF, 0xFF, 0xFF)


def write_png(path, w, h, px):
    raw = bytearray()
    stride = w * 4
    for y in range(h):
        raw.append(0)
        raw += px[y * stride:(y + 1) * stride]

    def chunk(tag, data):
        return (struct.pack('>I', len(data)) + tag + data +
                struct.pack('>I', zlib.crc32(tag + data) & 0xFFFFFFFF))

    out = b'\x89PNG\r\n\x1a\n'
    out += chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
    out += chunk(b'IDAT', zlib.compress(bytes(raw), 9))
    out += chunk(b'IEND', b'')
    with open(path, 'wb') as f:
        f.write(out)


def rrect_sdf(x, y, cx, cy, hw, hh, r):
    """Знаковое расстояние до скруглённого прямоугольника (<0 — внутри)."""
    dx = abs(x - cx) - (hw - r)
    dy = abs(y - cy) - (hh - r)
    ox, oy = max(dx, 0.0), max(dy, 0.0)
    return math.hypot(ox, oy) + min(max(dx, dy), 0.0) - r


def coverage(d):
    """SDF → альфа с одним пикселем сглаживания по краю."""
    return min(max(0.5 - d, 0.0), 1.0)


def tenge_parts(size, box_ratio, cy_ratio=0.5):
    """Три скруглённых прямоугольника, из которых собран знак ₸.

    Возвращает список (cx, cy, hw, hh, r) в пикселях.
    """
    h = size * box_ratio            # высота знака
    w = h * 0.80                    # ширина перекладин
    cx = size * 0.5
    top = size * cy_ratio - h / 2

    t = h * 0.150                   # толщина перекладины
    gap = h * 0.115                 # зазор между перекладинами
    stem_w = w * 0.185              # ширина ножки
    r_bar = t * 0.42
    r_stem = stem_w * 0.42

    bar1_cy = top + t / 2
    bar2_cy = top + t + gap + t / 2
    stem_top = bar2_cy + t / 2
    stem_h = (top + h) - stem_top

    return [
        (cx, bar1_cy, w / 2, t / 2, r_bar),
        (cx, bar2_cy, w / 2, t / 2, r_bar),
        (cx, stem_top + stem_h / 2, stem_w / 2, stem_h / 2, r_stem),
    ]


def render(w, h, corner_ratio=0.0, glyph_ratio=0.56, bg=True,
           glyph=True, cy_ratio=0.5):
    """Рисует иконку. corner_ratio=0 → квадрат, 0.5 → круг."""
    px = bytearray(w * h * 4)
    size = min(w, h)
    r = size * corner_ratio
    parts = tenge_parts(size, glyph_ratio, cy_ratio) if glyph else []
    # Знак центрируем по холсту (для широкого баннера w != h).
    dx = (w - size) / 2
    dy = (h - size) / 2

    for y in range(h):
        fy = y + 0.5
        # Градиент по диагонали: t зависит и от строки, и от столбца.
        row_t = fy / h
        base = y * w * 4
        for x in range(w):
            fx = x + 0.5
            a_bg = 1.0
            if bg:
                if corner_ratio > 0:
                    a_bg = coverage(rrect_sdf(fx, fy, w / 2, h / 2,
                                              w / 2, h / 2, r))
                if a_bg <= 0.0:
                    base += 4
                    continue

            t = min(max(0.5 * row_t + 0.5 * (fx / w), 0.0), 1.0)
            cr = C_TOP[0] + (C_BOT[0] - C_TOP[0]) * t
            cg = C_TOP[1] + (C_BOT[1] - C_TOP[1]) * t
            cb = C_TOP[2] + (C_BOT[2] - C_TOP[2]) * t

            if not bg:
                cr = cg = cb = 0.0
                a_bg = 0.0

            a_glyph = 0.0
            for (gcx, gcy, ghw, ghh, gr) in parts:
                a_glyph = max(a_glyph,
                              coverage(rrect_sdf(fx - dx, fy - dy,
                                                 gcx, gcy, ghw, ghh, gr)))

            if a_glyph > 0.0:
                out_a = a_bg + a_glyph * (1.0 - a_bg)
                if out_a > 0:
                    cr = (WHITE[0] * a_glyph + cr * a_bg * (1 - a_glyph)) / out_a
                    cg = (WHITE[1] * a_glyph + cg * a_bg * (1 - a_glyph)) / out_a
                    cb = (WHITE[2] * a_glyph + cb * a_bg * (1 - a_glyph)) / out_a
                a_bg = out_a

            px[base] = int(cr + 0.5)
            px[base + 1] = int(cg + 0.5)
            px[base + 2] = int(cb + 0.5)
            px[base + 3] = int(a_bg * 255 + 0.5)
            base += 4
    return px


def emit(path, w, h, **kw):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    write_png(path, w, h, render(w, h, **kw))
    print('  ', path, f'{w}x{h}')


def main(root):
    android = os.path.join(root, 'android/app/src/main/res')
    ios = os.path.join(root, 'ios/Runner/Assets.xcassets/AppIcon.appiconset')
    store = os.path.join(root, 'store')

    print('Android legacy (скруглённый квадрат):')
    for folder, s in [('mipmap-mdpi', 48), ('mipmap-hdpi', 72),
                      ('mipmap-xhdpi', 96), ('mipmap-xxhdpi', 144),
                      ('mipmap-xxxhdpi', 192)]:
        emit(os.path.join(android, folder, 'ic_launcher.png'), s, s,
             corner_ratio=0.22, glyph_ratio=0.54)

    print('iOS (полный квадрат, маску рисует система):')
    ios_sizes = [
        ('Icon-App-20x20@1x.png', 20), ('Icon-App-20x20@2x.png', 40),
        ('Icon-App-20x20@3x.png', 60), ('Icon-App-29x29@1x.png', 29),
        ('Icon-App-29x29@2x.png', 58), ('Icon-App-29x29@3x.png', 87),
        ('Icon-App-40x40@1x.png', 40), ('Icon-App-40x40@2x.png', 80),
        ('Icon-App-40x40@3x.png', 120), ('Icon-App-60x60@2x.png', 120),
        ('Icon-App-60x60@3x.png', 180), ('Icon-App-76x76@1x.png', 76),
        ('Icon-App-76x76@2x.png', 152), ('Icon-App-83.5x83.5@2x.png', 167),
        ('Icon-App-1024x1024@1x.png', 1024),
    ]
    for name, s in ios_sizes:
        emit(os.path.join(ios, name), s, s, corner_ratio=0.0, glyph_ratio=0.56)

    print('Play Store:')
    # Иконка стора: 512x512, без прозрачности — Play скругляет сам.
    emit(os.path.join(store, 'play-icon-512.png'), 512, 512,
         corner_ratio=0.0, glyph_ratio=0.56)
    # Feature graphic: 1024x500.
    emit(os.path.join(store, 'play-feature-1024x500.png'), 1024, 500,
         corner_ratio=0.0, glyph_ratio=0.62)


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else '.')
