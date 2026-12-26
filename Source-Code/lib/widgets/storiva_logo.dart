import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Custom-drawn Storiva emblem combining a heritage archway, an open chronicle
/// scroll/book, and a radiant antique-gold compass sun.
class StorivaLogo extends StatelessWidget {
  final double size;

  const StorivaLogo({super.key, this.size = 124});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [
            Color(0xFF421A1F),
            Color(0xFF2B1215),
          ],
        ),
        border: Border.all(
          color: const Color(0xFFD4AF37),
          width: 2.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD4AF37).withValues(alpha: 0.28),
            blurRadius: 28,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _StorivaEmblemPainter(),
      ),
    );
  }
}

class _StorivaEmblemPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;
    final cy = h * 0.5;

    final goldStroke = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.026
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final ivoryFill = Paint()
      ..color = const Color(0xFFF8F1E4)
      ..style = PaintingStyle.fill;

    final goldFill = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.fill;

    // Inner subtle ring
    canvas.drawCircle(
      Offset(cx, cy),
      w * 0.43,
      Paint()
        ..color = const Color(0xFFD4AF37).withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );

    // Heritage archway frame
    final archPath = Path()
      ..moveTo(w * 0.27, h * 0.72)
      ..lineTo(w * 0.27, h * 0.48)
      ..cubicTo(w * 0.27, h * 0.32, w * 0.42, h * 0.24, cx, h * 0.19)
      ..cubicTo(w * 0.58, h * 0.24, w * 0.73, h * 0.32, w * 0.73, h * 0.48)
      ..lineTo(w * 0.73, h * 0.72);
    canvas.drawPath(archPath, goldStroke);

    // Open chronicle / heritage book at the base of the arch
    final leftPage = Path()
      ..moveTo(cx, h * 0.74)
      ..quadraticBezierTo(w * 0.38, h * 0.68, w * 0.24, h * 0.72)
      ..lineTo(w * 0.24, h * 0.57)
      ..quadraticBezierTo(w * 0.38, h * 0.54, cx, h * 0.60)
      ..close();

    final rightPage = Path()
      ..moveTo(cx, h * 0.74)
      ..quadraticBezierTo(w * 0.62, h * 0.68, w * 0.76, h * 0.72)
      ..lineTo(w * 0.76, h * 0.57)
      ..quadraticBezierTo(w * 0.62, h * 0.54, cx, h * 0.60)
      ..close();

    canvas.drawPath(leftPage, ivoryFill);
    canvas.drawPath(rightPage, ivoryFill);
    canvas.drawPath(leftPage, goldStroke..strokeWidth = w * 0.018);
    canvas.drawPath(rightPage, goldStroke..strokeWidth = w * 0.018);

    // Radiant compass / heritage sun rising above the open book
    final sunCenter = Offset(cx, h * 0.42);
    canvas.drawCircle(sunCenter, w * 0.075, goldFill);

    const rayCount = 8;
    for (var i = 0; i < rayCount; i++) {
      final angle = (i * math.pi * 2) / rayCount;
      final inner = w * 0.105;
      final outer = i.isEven ? w * 0.165 : w * 0.135;
      final p1 = Offset(
        sunCenter.dx + math.cos(angle) * inner,
        sunCenter.dy + math.sin(angle) * inner,
      );
      final p2 = Offset(
        sunCenter.dx + math.cos(angle) * outer,
        sunCenter.dy + math.sin(angle) * outer,
      );
      canvas.drawLine(
        p1,
        p2,
        Paint()
          ..color = const Color(0xFFD4AF37)
          ..strokeWidth = w * 0.02
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
