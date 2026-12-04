import 'package:flutter/material.dart';

class Task4 extends StatelessWidget {
  const Task4({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(10),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          // crossAxisExtent 是网格可用的总宽度，按宽度断点决定列数
          final width = constraints.crossAxisExtent;
          final int crossAxisCount;
          if (width < 600) {
            crossAxisCount = 2;
          } else if (width < 1200) {
            crossAxisCount = 3;
          } else {
            crossAxisCount = 4;
          }
          return SliverGrid.count(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            children: List.generate(
              5,
              (index) => Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(color: Colors.yellow),
                child: Text('第$index个'),
              ),
            ),
          );
        },
      ),
    );
  }
}
