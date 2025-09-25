import 'package:flutter/material.dart';
import '../models/number.dart';

/// วาดกระดาน NxN
class BoardPainter extends CustomPainter {
  final List<Number> numInput;
  final int gridSize;
  final Set<MapEntry<int,int>> duplicateCells;

  BoardPainter({
    required this.numInput,
    required this.gridSize,
    required this.duplicateCells,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint gridPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2.5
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

    final Paint dupPaint = Paint()..color = Colors.red.shade200;    // สีแดงสำหรับ cell ซ้ำ
    // วาด background แดงสำหรับ cell ซ้ำ
    for (final dup in duplicateCells) {
      final rect = Rect.fromLTWH(
        dup.value * cellWidth,
        dup.key * cellHeight,
        cellWidth,
        cellHeight,
      );
      canvas.drawRect(rect, dupPaint);
    }

    // วาดเลขที่ถูกใส่ในบอร์ด
    for (final number in numInput) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: number.numIn.toString(),
          style: TextStyle(
            color: Colors.blue.shade800,
            fontSize: cellHeight * 0.6,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();

      // คำนวณให้อยู่กลาง cell
      final double x = number.col * cellWidth + (cellWidth - textPainter.width) / 2;
      final double y = number.row * cellHeight + (cellHeight - textPainter.height) / 2;

      textPainter.paint(canvas, Offset(x, y));
    }
  }

  @override
  bool shouldRepaint(covariant BoardPainter oldDelegate) {
    return oldDelegate.gridSize != gridSize;
  }
}