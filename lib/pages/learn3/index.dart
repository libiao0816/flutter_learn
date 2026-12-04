import 'package:flutter/material.dart';
import 'package:flutter_test_1/pages/learn3/task4.dart';
import 'package:flutter_test_1/pages/learn3/task5.dart';

class Learn3Page extends StatefulWidget {
  const Learn3Page({super.key});

  @override
  State<Learn3Page> createState() => _Learn3PageState();
}

class _Learn3PageState extends State<Learn3Page> {
  int _count = 0;

  void changeCount(int count) {
    if (_count + count < 0) return;
    setState(() {
      _count += count;
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build');
    return Scaffold(
      appBar: AppBar(title: const Text('学习3')),
      body: ListView(
        children: [
          // Task1(name: '张三', age: 18),
          // Task1(name: '李四', age: 20),
          // Task1(name: '王五', age: 22),
          // Task2(count: _count, onChangeCount: changeCount),
          // Task3(count: _count),
          const Task4(),
          const Task5(),
        ],
      ),
    );
  }
}
