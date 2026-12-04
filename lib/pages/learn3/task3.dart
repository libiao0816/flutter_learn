import 'package:flutter/material.dart';

class Task3 extends StatefulWidget {
  final int count;

  const Task3({super.key, required this.count});

  @override
  State<Task3> createState() => _Task3State();
}

class _Task3State extends State<Task3> {
  @override
  void initState() {
    debugPrint('initState');
    super.initState();
  }

  @override
  void didChangeDependencies() {
    debugPrint('didChangeDependencies');
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Container(child: null);
  }

  @override
  void didUpdateWidget(covariant Task3 oldWidget) {
    debugPrint('didUpdateWidget');
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    debugPrint('dispose');
    super.dispose();
  }
}
