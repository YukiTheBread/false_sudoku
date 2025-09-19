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
  bool _isGameOver = false;                 // Game over state กดได้แต่ clear board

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

  bool _checkRepeat() {
    final int n = _gridSize;
    final List<List<int>> moves = _getMovesList();
    
    // Check rows
    for (int row = 0; row < n; row++) {
      final seen = <int>{};
      for (int col = 0; col < moves[row].length; col++) {
        if (seen.contains(moves[row][col])) {
          return true; // Duplicate in row
        }
        seen.add(moves[row][col]);
      }
    }

    // Check columns
    final int m = moves[0].length;
    for (int col = 0; col < m; col++) {
      final seen = <int>{};
      for (int row = 0; row < n; row++) {
        if (seen.contains(moves[row][col])) {
          return true; // Duplicate in column
        }
        seen.add(moves[row][col]);
      }
    }
      return false; // No duplicates found
    }
  
  void _showPassDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Game Over!'),
          content: Text('no repeat number!'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                //_clearBoard();
              },
              child: const Text('Play Again'),
            ),
          ],
        );
      },
    );
  }

  void _showRepeatDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Game Over!'),
          content: const Text('there is a repeat number!'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                //_clearBoard();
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
      _isGameOver = false;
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
                      //_handleTap(localPos, boardSize);
                    }
                  },
                  child: CustomPaint(
                    size: boardSize,
                    painter: BoardPainter(
                      numInput: _numInput,
                      gridSize: _gridSize,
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