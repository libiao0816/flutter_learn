import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_test_1/main.dart';
import 'package:flutter_test_1/pages/learn4/task1.dart';
import 'package:flutter_test_1/pages/learn4/task2.dart';

void main() {
  testWidgets('Learn4 页面冒烟测试', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(Task1), findsOneWidget);
    expect(find.byType(Task2), findsOneWidget);
    expect(find.textContaining('姓名：'), findsWidgets);
    expect(find.textContaining('张三'), findsWidgets);
  });
}
