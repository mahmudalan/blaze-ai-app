import 'dart:math';
import 'package:flutter/material.dart';

class SmokeIndicatorPainter extends CustomPainter {
  final double progress; // Progress from 0.0 to 1.0
  final Color smokeColor;

  SmokeIndicatorPainter({required this.progress, required this.smokeColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const startAngle = pi * 0.85;
    const sweepAngle = pi * 1.3;

    // 1. Draw Background Arc
    final backgroundPaint = Paint()
      ..color = Colors.grey.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 15
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 7.5),
      startAngle,
      sweepAngle,
      false,
      backgroundPaint,
    );

    // 2. Draw Ticks and Labels
    final tickPaint = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    const maxSmokeValue = 400.0;
    const tickCount = 6;

    for (int i = 0; i <= tickCount; i++) {
      final tickProgress = i / tickCount;
      final angle = startAngle + sweepAngle * tickProgress;

      final inner = Offset(
        center.dx + (radius - 15) * cos(angle),
        center.dy + (radius - 15) * sin(angle),
      );
      final outer = Offset(
        center.dx + (radius - 20) * cos(angle),
        center.dy + (radius - 20) * sin(angle),
      );
      canvas.drawLine(inner, outer, tickPaint);

      final labelValue = (maxSmokeValue * tickProgress).round();
      final textPainter = TextPainter(
        text: TextSpan(
          text: '$labelValue',
          style: TextStyle(color: Colors.grey[600], fontSize: 10, fontWeight: FontWeight.bold),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      final textPoint = Offset(
        center.dx + (radius - 35) * cos(angle) - textPainter.width / 2,
        center.dy + (radius - 35) * sin(angle) - textPainter.height / 2,
      );
      textPainter.paint(canvas, textPoint);
    }

    // 3. Draw Progress Arc, Glow, and Indicator Dot
    if (progress > 0) {
      final currentProgressAngle = sweepAngle * progress.clamp(0.0, 1.0); // Clamp progress to max 1.0
      
      // Progress Arc
      final progressPaint = Paint()
        ..shader = LinearGradient(
          colors: [smokeColor.withOpacity(0.7), smokeColor],
        ).createShader(Rect.fromCircle(center: center, radius: radius))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 15
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - 7.5),
        startAngle,
        currentProgressAngle,
        false,
        progressPaint,
      );

      // Indicator Dot
      final indicatorAngle = startAngle + currentProgressAngle;
      final indicatorPoint = Offset(
        center.dx + (radius - 7.5) * cos(indicatorAngle),
        center.dy + (radius - 7.5) * sin(indicatorAngle),
      );
      canvas.drawCircle(indicatorPoint, 5, Paint()..color = Colors.white);
      canvas.drawCircle(indicatorPoint, 3, Paint()..color = smokeColor);
    }
  }

  @override
  bool shouldRepaint(covariant SmokeIndicatorPainter oldDelegate) {
    return progress != oldDelegate.progress || smokeColor != oldDelegate.smokeColor;
  }
} 