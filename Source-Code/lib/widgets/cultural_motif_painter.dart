import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Paints a layered cultural & heritage background featuring concentric
/// mandala filigree, carved archway silhouettes, and warm golden-hour lighting.
class CulturalMotifPainter extends CustomPainter {
  final double animationValue;

  const CulturalMotifPainter({this.animationValue = 0.0});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.44);

    // 1. Base atmospheric heritage gradient (deep twilight indigo -> maroon -> terracotta)
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF171A2B), // Twilight heritage indigo
          Color(0xFF2B1215), // Deep maroon
          Color(0xFF4A1E1B), // Burnt sienna
          Color(0xFF201311), // Grounded obsidian
        ],
        stops: [0.0, 0.38, 0.72, 1.0],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bgPaint);

    // 2. Warm golden-hour radial aura behind the logo
    final glowRadius = size.shortestSide * 0.75;
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFD4AF37).withValues(alpha: 0.24),
          const Color(0xFF9E3B24).withValues(alpha: 0.14),
          Colors.transparent,
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: glowRadius));
    canvas.drawCircle(center, glowRadius, glowPaint);

    // 3. Concentric mandala & lotus-petal filigree rings
    _drawMandalaRing(
      canvas,
      center,
      radius: size.shortestSide * 0.42,
      petals: 16,
      rotation: animationValue * math.pi * 0.05,
      color: const Color(0xFFD4AF37).withValues(alpha: 0.12),
      strokeWidth: 1.2,
    );
    _drawMandalaRing(
      canvas,
      center,
      radius: size.shortestSide * 0.31,
      petals: 12,
      rotation: -animationValue * math.pi * 0.07,
      color: const Color(0xFFF8F1E4).withValues(alpha: 0.09),
      strokeWidth: 1.0,
    );

    // 4. Geometric heritage star-lattice border at top and bottom
    _drawCornerFiligree(canvas, size);

    // 5. Carved sandstone archway silhouettes framing the composition
    _drawHeritageArch(
      canvas,
      size,
      inset: 20,
      color: const Color(0xFFD4AF37).withValues(alpha: 0.16),
      strokeWidth: 1.4,
    );
    _drawHeritageArch(
      canvas,
      size,
      inset: 32,
      color: const Color(0xFFF8F1E4).withValues(alpha: 0.07),
      strokeWidth: 0.9,
    );
  }

  void _drawMandalaRing(
    Canvas canvas,
    Offset center, {
    required double radius,
    required int petals,
    required double rotation,
    required Color color,
    required double strokeWidth,
  }) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, paint);
    canvas.drawCircle(center, radius * 0.86, paint);

    final angleStep = (2 * math.pi) / petals;
    for (var i = 0; i < petals; i++) {
      final angle = rotation + i * angleStep;
      final p1 = Offset(
        center.dx + math.cos(angle) * radius * 0.72,
        center.dy + math.sin(angle) * radius * 0.72,
      );
      final p2 = Offset(
        center.dx + math.cos(angle) * radius * 1.04,
        center.dy + math.sin(angle) * radius * 1.04,
      );
      final ctrl1 = Offset(
        center.dx + math.cos(angle - angleStep * 0.35) * radius * 0.92,
        center.dy + math.sin(angle - angleStep * 0.35) * radius * 0.92,
      );
      final ctrl2 = Offset(
        center.dx + math.cos(angle + angleStep * 0.35) * radius * 0.92,
        center.dy + math.sin(angle + angleStep * 0.35) * radius * 0.92,
      );

      final path = Path()
        ..moveTo(p1.dx, p1.dy)
        ..quadraticBezierTo(ctrl1.dx, ctrl1.dy, p2.dx, p2.dy)
        ..quadraticBezierTo(ctrl2.dx, ctrl2.dy, p1.dx, p1.dy);
      canvas.drawPath(path, paint);
    }
  }

  void _drawHeritageArch(
    Canvas canvas,
    Size size, {
    required double inset,
    required Color color,
    required double strokeWidth,
  }) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final left = inset;
    final right = size.width - inset;
    final bottom = size.height - inset;
    final archStartY = size.height * 0.28;
    final apexY = inset + 26;
    final midX = size.width * 0.5;

    final path = Path()
      ..moveTo(left, bottom)
      ..lineTo(left, archStartY)
      ..cubicTo(
        left,
        archStartY - 60,
        midX - 55,
        apexY + 26,
        midX,
        apexY,
      )
      ..cubicTo(
        midX + 55,
        apexY + 26,
        right,
        archStartY - 60,
        right,
        archStartY,
      )
      ..lineTo(right, bottom)
      ..close();

    canvas.drawPath(path, paint);
  }

  void _drawCornerFiligree(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD4AF37).withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    const step = 36.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(
        Offset(x, size.height - 54),
        Offset(x + step * 0.5, size.height - 34),
        paint,
      );
      canvas.drawLine(
        Offset(x + step * 0.5, size.height - 34),
        Offset(x + step, size.height - 54),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CulturalMotifPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
