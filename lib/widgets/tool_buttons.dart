import 'package:flutter/material.dart';

class ToolButtons extends StatelessWidget {
  final bool isGameOver;
  final VoidCallback clearBoard;

  const ToolButtons({
    super.key,
    required this.clearBoard,
    required this.isGameOver,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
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