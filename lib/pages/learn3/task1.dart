import 'package:flutter/material.dart';

class Task1 extends StatelessWidget {
  final String name;
  final int age;

  const Task1({super.key, required this.name, required this.age});

  @override
  Widget build(BuildContext context) {
    return Row(children: [Text(name), Text(age.toString())]);
  }
}
