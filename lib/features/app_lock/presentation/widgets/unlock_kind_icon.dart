import 'package:flutter/material.dart';

import '../../domain/device_authenticator.dart';

/// Значок способа разблокировки: Face ID — рамка с лицом (как в макете
/// E1), Touch ID — отпечаток, иначе — открытый замок.
class UnlockKindIcon extends StatelessWidget {
  const UnlockKindIcon({
    super.key,
    required this.kind,
    this.size = 24,
    this.color,
    this.strokeWidth = 2,
  });

  final DeviceUnlockKind kind;
  final double size;
  final Color? color;

  /// Толщина линий Face ID в долях сетки 24×24.
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final Color tint = color ?? IconTheme.of(context).color ?? Colors.black;
    return switch (kind) {
      DeviceUnlockKind.faceId => CustomPaint(
        size: Size.square(size),
        painter: _FaceIdPainter(color: tint, strokeWidth: strokeWidth),
      ),
      DeviceUnlockKind.touchId => Icon(
        Icons.fingerprint_rounded,
        size: size,
        color: tint,
      ),
      DeviceUnlockKind.other => Icon(
        Icons.lock_open_rounded,
        size: size,
        color: tint,
      ),
    };
  }
}

/// Знак Face ID по сетке 24×24: четыре уголка, глаза, нос и улыбка.
class _FaceIdPainter extends CustomPainter {
  const _FaceIdPainter({required this.color, required this.strokeWidth});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24, size.height / 24);
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    const Radius r = Radius.circular(2);
    final Path path = Path()
      ..moveTo(4, 8)
      ..lineTo(4, 6)
      ..arcToPoint(const Offset(6, 4), radius: r)
      ..lineTo(8, 4)
      ..moveTo(16, 4)
      ..lineTo(18, 4)
      ..arcToPoint(const Offset(20, 6), radius: r)
      ..lineTo(20, 8)
      ..moveTo(20, 16)
      ..lineTo(20, 18)
      ..arcToPoint(const Offset(18, 20), radius: r)
      ..lineTo(16, 20)
      ..moveTo(8, 20)
      ..lineTo(6, 20)
      ..arcToPoint(const Offset(4, 18), radius: r)
      ..lineTo(4, 16)
      // Глаза, нос, улыбка.
      ..moveTo(9, 9)
      ..lineTo(9, 10.5)
      ..moveTo(15, 9)
      ..lineTo(15, 10.5)
      ..moveTo(12.2, 9)
      ..lineTo(12.2, 13.3)
      ..lineTo(11, 13.3)
      ..moveTo(9.5, 16)
      ..arcToPoint(
        const Offset(14.5, 16),
        radius: const Radius.circular(3.6),
        clockwise: false,
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_FaceIdPainter old) =>
      old.color != color || old.strokeWidth != strokeWidth;
}
