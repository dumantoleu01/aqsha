import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';

import '../../domain/banknote_person.dart';

/// Контур символа [symbol] в квадрате 64×64 (как в макете).
Path personSymbolPath(PersonSymbol symbol) => switch (symbol) {
  PersonSymbol.geometry =>
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(32, 32), radius: 22))
      ..moveTo(32, 10)
      ..lineTo(51, 43)
      ..lineTo(13, 43)
      ..close()
      ..moveTo(10, 32)
      ..lineTo(54, 32),
  PersonSymbol.dombra =>
    Path()
      ..moveTo(32, 58)
      ..cubicTo(22, 58, 18, 50, 18, 43)
      ..cubicTo(18, 34, 26, 30, 32, 30)
      ..cubicTo(38, 30, 46, 34, 46, 43)
      ..cubicTo(46, 50, 42, 58, 32, 58)
      ..moveTo(32, 30)
      ..lineTo(32, 6)
      ..moveTo(28, 6)
      ..lineTo(36, 6)
      ..moveTo(30, 44)
      ..lineTo(30, 10)
      ..moveTo(34, 44)
      ..lineTo(34, 10),
  PersonSymbol.compass =>
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(32, 32), radius: 22))
      ..moveTo(32, 14)
      ..lineTo(38, 32)
      ..lineTo(32, 50)
      ..lineTo(26, 32)
      ..close()
      ..moveTo(32, 4)
      ..lineTo(32, 9)
      ..moveTo(32, 55)
      ..lineTo(32, 60)
      ..moveTo(4, 32)
      ..lineTo(9, 32)
      ..moveTo(55, 32)
      ..lineTo(60, 32),
  PersonSymbol.quill =>
    Path()
      ..moveTo(14, 50)
      ..lineTo(40, 24)
      ..cubicTo(46, 18, 52, 14, 54, 12)
      ..cubicTo(52, 18, 48, 22, 42, 28)
      ..lineTo(22, 52)
      ..close()
      ..moveTo(14, 50)
      ..lineTo(10, 56)
      ..moveTo(26, 57)
      ..lineTo(54, 57),
  PersonSymbol.banner =>
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(18, 6), radius: 2))
      ..moveTo(18, 8)
      ..lineTo(18, 58)
      ..moveTo(12, 58)
      ..lineTo(24, 58)
      ..moveTo(18, 12)
      ..lineTo(50, 12)
      ..lineTo(43, 20)
      ..lineTo(50, 28)
      ..lineTo(18, 28),
  PersonSymbol.shanyrak =>
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(32, 32), radius: 22))
      ..addOval(Rect.fromCircle(center: const Offset(32, 32), radius: 9))
      ..moveTo(27, 11)
      ..quadraticBezierTo(23, 32, 27, 53)
      ..moveTo(37, 11)
      ..quadraticBezierTo(41, 32, 37, 53)
      ..moveTo(11, 27)
      ..quadraticBezierTo(32, 23, 53, 27)
      ..moveTo(11, 37)
      ..quadraticBezierTo(32, 41, 53, 37),
};

/// Символ штрихом цвета [color]; [progress] 0…1 — какая часть контура уже
/// прорисована (по порядку линий).
class PersonSymbolPainter extends CustomPainter {
  PersonSymbolPainter({
    required this.symbol,
    required this.color,
    this.progress = 1,
    this.strokeWidth = 2,
  });

  final PersonSymbol symbol;
  final Color color;
  final double progress;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = size.shortestSide / 64;
    canvas
      ..save()
      ..scale(scale);
    canvas.drawPath(
      _head(personSymbolPath(symbol)),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth / scale
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.restore();
  }

  /// Начало контура длиной [progress] от всей длины.
  Path _head(Path path) {
    if (progress >= 1) return path;
    final List<PathMetric> metrics = path.computeMetrics().toList();
    final double total = metrics.fold<double>(
      0,
      (double sum, PathMetric m) => sum + m.length,
    );
    double left = total * progress.clamp(0, 1);
    final Path head = Path();
    for (final PathMetric m in metrics) {
      if (left <= 0) break;
      head.addPath(m.extractPath(0, left.clamp(0, m.length)), Offset.zero);
      left -= m.length;
    }
    return head;
  }

  @override
  bool shouldRepaint(PersonSymbolPainter old) =>
      old.symbol != symbol ||
      old.color != color ||
      old.progress != progress ||
      old.strokeWidth != strokeWidth;
}
