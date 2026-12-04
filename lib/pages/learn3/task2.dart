import 'package:flutter/material.dart';

class Task2 extends StatelessWidget {
  final int count;

  final Function(int) onChangeCount;

  const Task2({super.key, required this.count, required this.onChangeCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ElevatedButton(
          onPressed: () => onChangeCount(1),
          child: const Text('+'),
        ),
        Text(count.toString()),
        ElevatedButton(
          onPressed: () => onChangeCount(-1),
          child: const Text('-'),
        ),
      ],
    );
  }
}
