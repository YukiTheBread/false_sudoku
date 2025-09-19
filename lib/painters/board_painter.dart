import 'package:flutter/material.dart';
import '../models/number.dart';

/// วาดกระดาน NxN และเครื่องหมาย 'O' / 'X'
class BoardPainter extends CustomPainter {
  final List<Number> numInput;
  final int gridSize;

  BoardPainter({
    required this.numInput,
    required this.gridSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint gridPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final double cellWidth = size.width / gridSize;
    final double cellHeight = size.height / gridSize;

    // วาดเส้นตั้ง
    for (int i = 1; i < gridSize; i++) {
      final double x = cellWidth * i;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    // วาดเส้นนอน
    for (int i = 1; i < gridSize; i++) {
      final double y = cellHeight * i;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant BoardPainter oldDelegate) {
    return oldDelegate.gridSize != gridSize;
  }
}