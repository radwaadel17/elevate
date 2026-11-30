import 'package:flutter/material.dart';

void main() {
  runApp(const ElevateTask());
}
class ElevateTask extends StatelessWidget {
  const ElevateTask({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Elevate Task'),
        ),
        body: const Center(
          child: Text('Hello, World!'),
        ),
      )
    );
  }
}

