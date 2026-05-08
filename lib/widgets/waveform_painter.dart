import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedWaveformPainter extends CustomPainter {
  final double phase;
  final Color primaryColor;
  final Color secondaryColor;

  const AnimatedWaveformPainter({
    required this.phase,
    this.primaryColor = const Color(0xFF4B8EFF),
    this.secondaryColor = const Color(0xFFADC6FF),
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final midY = h / 2;

    final paint1 = Paint()
      ..color = primaryColor
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final paint2 = Paint()
      ..color = secondaryColor.withOpacity(0.5)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path1 = Path();
    final path2 = Path();
    path1.moveTo(0, midY);
    path2.moveTo(0, midY);

    for (double x = 0; x <= w; x++) {
      final t = x / w;
      final y1 = midY + sin(t * 6 * pi + phase) * (h * 0.35);
      final y2 = midY + sin(t * 4 * pi + phase * 0.7) * (h * 0.25) +
          cos(t * 8 * pi + phase * 1.3) * (h * 0.1);
      if (x == 0) {
        path1.moveTo(x, y1);
        path2.moveTo(x, y2);
      } else {
        path1.lineTo(x, y1);
        path2.lineTo(x, y2);
      }
    }
    canvas.drawPath(path1, paint1);
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(AnimatedWaveformPainter old) => old.phase != phase;
}

class OrangeWaveformPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFEF6719)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();
    const points = [
      [0, 50], [40, 50], [50, 20], [60, 80], [70, 50],
      [120, 50], [130, 10], [145, 90], [160, 50],
      [220, 50], [230, 30], [240, 70], [250, 50],
      [310, 50], [320, 15], [335, 85], [350, 50], [400, 50],
    ];

    final scaleX = size.width / 400;
    final scaleY = size.height / 100;

    path.moveTo(points[0][0] * scaleX, points[0][1] * scaleY);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i][0] * scaleX, points[i][1] * scaleY);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CircularGaugePainter extends CustomPainter {
  final double percentage;
  final Color trackColor;
  final Color progressColor;

  const CircularGaugePainter({
    required this.percentage,
    this.trackColor = const Color(0xFF444851),
    this.progressColor = const Color(0xFFB6C6ED),
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (min(size.width, size.height) / 2) - 4;

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    final sweepAngle = 2 * pi * (percentage / 100);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(CircularGaugePainter old) => old.percentage != percentage;
}
