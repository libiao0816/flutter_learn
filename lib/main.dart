import 'package:flutter/material.dart';
import 'pages/learn4/index.dart';

void main() {
  debugPrintRebuildDirtyWidgets = true; // material.dart 已导出，无需额外 import

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.grey,
          dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
        ),
      ),
      home: Learn4Page(),
    );
  }
}
