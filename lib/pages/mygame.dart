import 'package:flutter/material.dart';
import '../models/number.dart';
import '../painters/board_painter.dart';
import '../widgets/tool_buttons.dart';

class myGame extends StatefulWidget {
  const myGame({super.key});

  @override
  State<myGame> createState() => _myGameState();
}

class _myGameState extends State<myGame> {
  final List<Number> _numInput = <Number>[];
  int _selectedTool = 1;
  bool _isGameOver = false;                       // Game over state กดได้แต่ clear board
  Set<MapEntry<int,int>> _duplicateCells = {};    // Cells with duplicate numbers


  static const int _gridSize = 5; // Define grid size consistently
  static const int _emptyCell = 0;

  /// Converts the current [_numInput] list into a 2D list representing the grid state.
  List<List<int>> _getMovesList() {
    final int n = _gridSize;
    List<List<int>> moves = List<List<int>>.generate(
      n,
      (int row) => List<int>.filled(n, _emptyCell),
    );

    for (final Number num in _numInput) {
      moves[num.row][num.col] = num.numIn;
    }
    return moves;
  }

  Set<MapEntry<int,int>> _checkRepeat() {
    final int n = _gridSize;
    final moves = _getMovesList();
    final duplicates = <MapEntry<int,int>>{};

    // Check rows
    for (int row = 0; row < n; row++) {
      final seen = <int, int>{}; // num -> col
      for (int col = 0; col < n; col++) {
        final val = moves[row][col];
        if (val != _emptyCell) {
          if (seen.containsKey(val)) {
            duplicates.add(MapEntry(row, col));
            duplicates.add(MapEntry(row, seen[val]!));
          } else {
            seen[val] = col;
          }
        }
      }
    }

    // Check cols
    for (int col = 0; col < n; col++) {
      final seen = <int, int>{}; // num -> row
      for (int row = 0; row < n; row++) {
        final val = moves[row][col];
        if (val != _emptyCell) {
          if (seen.containsKey(val)) {
            duplicates.add(MapEntry(row, col));
            duplicates.add(MapEntry(seen[val]!, col));
          } else {
            seen[val] = row;
          }
        }
      }
    }

    return duplicates;
  }

  bool findXinR(x, r) {
    final moves = _getMovesList();
    for (int c = 0; c < _gridSize; c++) {
      if (r > _gridSize) {
        throw Exception('Row index out of bounds');
      }
      //if (moves[r].contains(x)) {
      if (moves[r][c] == x) {
        return true;
      }
  }
    return false;
  }

  void _showGameOverDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Game Over!'),
          content: const Text('You Won!'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _clearBoard();
              },
              child: const Text('Play Again'),
            ),
          ],
        );
      },
    );
  }

  void _selectTool(int tool) {
    if (!_isGameOver) {
      setState(() {
        _selectedTool = tool;
      });
    }
  }

  void _clearBoard() {
    setState(() {
      _numInput.clear();
      _duplicateCells.clear();
      _isGameOver = false;
    });
  }

  void _handleTap(Offset localPosition, Size boardSize) {
    if (_isGameOver) return;

    final double cellWidth = boardSize.width / _gridSize;
    final double cellHeight = boardSize.height / _gridSize;

    final int col = (localPosition.dx / cellWidth).floor();
    final int row = (localPosition.dy / cellHeight).floor();

    if (row < 0 || row >= _gridSize || col < 0 || col >= _gridSize) return;

    setState(() {
      // ลบของเก่าใน cell เดียวกัน (ถ้ามี)
      _numInput.removeWhere((n) => n.row == row && n.col == col);

      // เพิ่มเลขใหม่
      _numInput.add(Number(
        position: Offset(col * cellWidth, row * cellHeight),
        numIn: _selectedTool,
        row: row,
        col: col,
      ));

      _duplicateCells = _checkRepeat();

      // ตรวจสอบว่าเกมจบหรือยัง (ไม่มีช่องว่างและไม่มีเลขซ้ำ)
      if (_numInput.length == _gridSize * _gridSize && _duplicateCells.isEmpty) {
        _isGameOver = true;
        _showGameOverDialog();
      }
      /* if (findXinR(4, 1)) {
        _showGameOverDialog();
      } */
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('False Sudoku $_gridSize x $_gridSize'), centerTitle: true),
      body: Column(
        children: <Widget>[
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final Size boardSize = Size(
                  constraints.maxWidth,
                  constraints.maxHeight,
                );

                return GestureDetector(
                  onTapDown: (details) {
                    final RenderBox? box =
                        context.findRenderObject() as RenderBox?;
                    if (box != null) {
                      final Offset localPos =
                          box.globalToLocal(details.globalPosition);
                      _handleTap(localPos, boardSize);
                    }
                  },
                  child: CustomPaint(
                    size: boardSize,
                    painter: BoardPainter(
                      numInput: _numInput,
                      gridSize: _gridSize,
                      duplicateCells: _duplicateCells,
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ToolButtons(
              selectedTool: _selectedTool,
              isGameOver: _isGameOver,
              clearBoard: _clearBoard,
              gridSize: _gridSize,
              selectTool: _selectTool,
            ),
          ),
        ],
      ),
    );
  }
}