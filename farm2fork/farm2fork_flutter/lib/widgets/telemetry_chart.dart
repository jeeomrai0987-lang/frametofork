import 'dart:math' as math;

import 'package:farm2fork_client/farm2fork_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme.dart';

/// Smooth dual-series area chart for temperature (°C) and humidity (%).
class TelemetryChart extends StatelessWidget {
  const TelemetryChart({super.key, required this.readings});

  final List<Reading> readings;

  @override
  Widget build(BuildContext context) {
    if (readings.isEmpty) {
      return const SizedBox(
        height: 220,
        child: Center(
          child: Text(
            'No readings yet. Start the sensor simulator or ingest a reading.',
            style: TextStyle(color: F2fColors.muted, fontSize: 13),
          ),
        ),
      );
    }

    final ordered = readings.reversed.toList();
    return SizedBox(
      height: 230,
      width: double.infinity,
      child: CustomPaint(
        painter: _TelemetryPainter(ordered),
      ),
    );
  }
}

class _TelemetryPainter extends CustomPainter {
  _TelemetryPainter(this.data);

  final List<Reading> data;

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 36.0;
    const rightPad = 12.0;
    const topPad = 12.0;
    const bottomPad = 26.0;
    final chartW = size.width - leftPad - rightPad;
    final chartH = size.height - topPad - bottomPad;
    if (chartW <= 0 || chartH <= 0) return;

    var maxVal = 100.0;
    for (final r in data) {
      maxVal = math.max(maxVal, math.max(r.temperature, r.humidity));
    }
    maxVal = (maxVal / 20).ceil() * 20.0;
    const minVal = 0.0;

    final gridPaint = Paint()
      ..color = const Color(0xFF203B35)
      ..strokeWidth = 1;

    final labelPainter = TextPainter(textDirection: TextDirection.ltr);

    // Horizontal dashed grid + Y labels
    const steps = 4;
    for (var i = 0; i <= steps; i++) {
      final t = i / steps;
      final y = topPad + chartH * (1 - t);
      _drawDashedLine(
        canvas,
        Offset(leftPad, y),
        Offset(leftPad + chartW, y),
        gridPaint,
      );
      final val = (minVal + (maxVal - minVal) * t).round();
      labelPainter.text = TextSpan(
        text: '$val',
        style: const TextStyle(color: Color(0xFF76918A), fontSize: 10),
      );
      labelPainter.layout();
      labelPainter.paint(
        canvas,
        Offset(leftPad - labelPainter.width - 8, y - labelPainter.height / 2),
      );
    }

    // X-axis time labels (up to 6 evenly spaced ticks)
    final tickCount = math.min(6, data.length);
    for (var i = 0; i < tickCount; i++) {
      final idx = tickCount == 1
          ? 0
          : ((data.length - 1) * i / (tickCount - 1)).round();
      final x = data.length == 1
          ? leftPad + chartW / 2
          : leftPad + chartW * (idx / (data.length - 1));
      final dt = data[idx].recordedAt.toLocal();
      final hh = dt.hour.toString().padLeft(2, '0');
      final mm = dt.minute.toString().padLeft(2, '0');
      labelPainter.text = TextSpan(
        text: '$hh:$mm',
        style: const TextStyle(color: Color(0xFF76918A), fontSize: 10),
      );
      labelPainter.layout();
      final dx = (x - labelPainter.width / 2)
          .clamp(leftPad, size.width - labelPainter.width);
      labelPainter.paint(canvas, Offset(dx, topPad + chartH + 8));
    }

    double xAt(int i) => data.length == 1
        ? leftPad + chartW / 2
        : leftPad + chartW * (i / (data.length - 1));

    double yAt(double v) =>
        topPad + chartH * (1 - ((v - minVal) / (maxVal - minVal)).clamp(0, 1));

    // Humidity line
    final humPoints = [
      for (var i = 0; i < data.length; i++)
        Offset(xAt(i), yAt(data[i].humidity)),
    ];
    _drawLine(canvas, humPoints, F2fColors.blueLine, 2.0);

    // Temperature area + line
    final tempPoints = [
      for (var i = 0; i < data.length; i++)
        Offset(xAt(i), yAt(data[i].temperature)),
    ];
    if (tempPoints.length > 1) {
      final fillPath = _buildSmoothPath(tempPoints)
        ..lineTo(tempPoints.last.dx, topPad + chartH)
        ..lineTo(tempPoints.first.dx, topPad + chartH)
        ..close();
      final fillPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF72D6A4).withValues(alpha: 0.30),
            const Color(0xFF72D6A4).withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromLTWH(leftPad, topPad, chartW, chartH));
      canvas.drawPath(fillPath, fillPaint);
    }
    _drawLine(canvas, tempPoints, const Color(0xFF72D6A4), 2.5);

    // Latest dots
    if (tempPoints.isNotEmpty) {
      canvas.drawCircle(
        tempPoints.last,
        3.5,
        Paint()..color = const Color(0xFF72D6A4),
      );
      canvas.drawCircle(
        humPoints.last,
        3.0,
        Paint()..color = F2fColors.blueLine,
      );
    }
  }

  Path _buildSmoothPath(List<Offset> points) {
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final prev = points[i - 1];
      final curr = points[i];
      final cx = (prev.dx + curr.dx) / 2;
      path.cubicTo(cx, prev.dy, cx, curr.dy, curr.dx, curr.dy);
    }
    return path;
  }

  void _drawLine(Canvas canvas, List<Offset> points, Color color, double width) {
    if (points.length < 2) return;
    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(_buildSmoothPath(points), paint);
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const dash = 4.0;
    const gap = 5.0;
    var x = start.dx;
    while (x < end.dx) {
      canvas.drawLine(
        Offset(x, start.dy),
        Offset(math.min(x + dash, end.dx), start.dy),
        paint,
      );
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _TelemetryPainter oldDelegate) {
    return oldDelegate.data != data;
  }
}
