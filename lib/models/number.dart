import 'package:flutter/material.dart';

/// บอกว่าจะวาด เลข ที่ตำแหน่งไหน
class Number {
  final Offset position;
  final int numIn;
  final int row;
  final int col;

  Number({
    required this.position,
    required this.numIn,
    required this.row,
    required this.col,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Number &&
          runtimeType == other.runtimeType &&
          position == other.position &&
          numIn == other.numIn &&
          row == other.row &&
          col == other.col;

  @override
  int get hashCode =>
      position.hashCode ^ numIn.hashCode ^ row.hashCode ^ col.hashCode;
}