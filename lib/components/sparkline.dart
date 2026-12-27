import 'dart:math';
import 'package:flutter/material.dart';

class Sparkline extends StatelessWidget {
  const Sparkline(this.data, this.color, {super.key});
  final List<double> data;
  final Color color;
  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _Painter(data, color), size: Size.infinite);
}

class _Painter extends CustomPainter {
  _Painter(this.data, this.color);
  final List<double> data;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final lo = data.reduce(min);
    final range = max(data.reduce(max) - lo, 0.5);
    final path = Path();
    for (var i = 0; i < data.length; i++) {
      final x = size.width * i / (data.length - 1);
      final y = size.height * (1 - (data[i] - lo) / range);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
  }

  @override
  bool shouldRepaint(_Painter old) => old.data != data || old.color != color;
}
