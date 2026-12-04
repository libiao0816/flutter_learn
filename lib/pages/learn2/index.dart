import 'package:flutter/material.dart';
import 'package:flutter_test_1/pages/learn2/user.dart';

class Learn2Page extends StatelessWidget {
  const Learn2Page({super.key});

  void _task1() {
    final User user = User.fromJson({
      'name': '张三',
      'age': 18,
      'email': 'zhangsan@example.com',
      'role': RoleCode.pw.code,
    });
    debugPrint(user.toString());
  }

  Future<String> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    if (username == 'admin' && password == '123456') {
      return 'success';
    } else {
      throw Exception('login failed');
    }
  }

  Future<void> _task2() async {
    try {
      final result = await login('admin', '1123456');
      debugPrint(result);
    } catch (e) {
      debugPrint('登录出错: $e');
    }
  }

  void _task3() {
    List<Map<String, dynamic>> users = [];
    users.add({"name": "张三", "age": 18});
    users.add({"name": "李四", "age": 20});
    users.add({"name": "王五", "age": 22});
    users.add({"name": "赵六", "age": 24});

    debugPrint(users.where((item) => item['age'] > 18).toString());

    users.map((i) => i["name"]).toString();

    double n = 0;
    for (final i in users) {
      n += i["age"];
    }
    debugPrint((n / users.length).toString());
  }

  Stream<int> task4() async* {
    for (int i = 5; i >= 0; i--) {
      await Future.delayed(const Duration(seconds: 1));
      yield i;
    }
  }

  @override
  Widget build(BuildContext context) {
    _task1();
    _task2();
    _task3();

    task4().listen(
      (event) => debugPrint(event.toString()),
      onError: (e) => debugPrint(e.toString()),
      onDone: () => debugPrint('done'),
    );

    return Scaffold(appBar: null, body: null);
  }
}
