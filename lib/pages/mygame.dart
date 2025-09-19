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
  List<Number> _numInput = <Number>[];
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
    for (int r = 0; r < n; r++) {
      int current = moves[r][0];
      int checker = moves[r][n];
      if (current != 0 && checker != 0 && current != checker) {
            checker = moves[r][n-1];
        return true;
      }
    }
    return false;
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

  void _showDrawDialog() {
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