import 'package:material_ui/material_ui.dart';
import 'package:flutter_test_project/gradient_container.dart';

void main() {
  const colors = [
    Color.fromARGB(255, 67, 7, 109),
    Color.fromARGB(255, 170, 36, 116),
    Color.fromARGB(255, 98, 56, 129),
  ];

  runApp(
    MaterialApp(
      home: Scaffold(
        body: GradientContainer(colors: colors),
      ),
    ),
  );
}
