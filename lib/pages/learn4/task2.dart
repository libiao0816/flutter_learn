import 'package:flutter/material.dart';

class Task2 extends StatelessWidget {
  final List<String> items;

  const Task2({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: items.map((e) => _Item(text: e)).toList(),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final String text;

  const _Item({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(text, style: const TextStyle(color: Colors.red)),
    );
  }
}
