import 'package:flutter/material.dart';

class ToolButtons extends StatelessWidget {
  final int selectedTool;
  final int gridSize;
  final bool isGameOver;
  final VoidCallback clearBoard;
  final ValueChanged<int> selectTool;

  const ToolButtons({
    super.key,
    required this.selectedTool,
    required this.gridSize,
    required this.clearBoard,
    required this.isGameOver,
    required this.selectTool,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
      for (int i = 1; i <= gridSize; i++)
        ElevatedButton(
          onPressed: isGameOver ? null : () => selectTool(i),
          style: ElevatedButton.styleFrom(
            backgroundColor:
                selectedTool == i ? Colors.blue.shade100 : null,
            foregroundColor:
                selectedTool == i ? Colors.blue.shade800 : null,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
          child: Text('$i'),
        ),
        ElevatedButton.icon(
          onPressed: clearBoard,
          icon: const Icon(Icons.delete_sweep_outlined),
          label: const Text('Clear All'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey.shade200,
            foregroundColor: Colors.grey.shade800,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}