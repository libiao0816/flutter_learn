import 'package:flutter/material.dart';
import 'package:flutter_test_1/pages/learn4/task3.dart';
import 'package:flutter_test_1/pages/learn4/task2.dart';
import 'package:flutter_test_1/pages/learn4/task1.dart';
import 'package:flutter_test_1/pages/learn4/task4.dart';

class Learn4Page extends StatelessWidget {
  const Learn4Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: const Task1(
                name: '张三张三张三张三张三张三张三张三张三张三张三',
                age: 128,
                sex: '男',
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: const Task2(
                items: [
                  '张三',
                  '李四',
                  '王五',
                  '赵六',
                  '孙七',
                  '周八',
                  '吴九',
                  '郑十',
                  '钱一',
                  '王五',
                  '赵六',
                  '孙七',
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: const Task3(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 10)),
          const Task4(),
        ],
      ),
    );
  }
}
