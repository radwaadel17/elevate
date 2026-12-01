import 'package:elevate/home/presentation/widgets/custom-grid-view.dart';
import 'package:flutter/material.dart';

class BigTabletLayout extends StatelessWidget {
  const BigTabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: CustomGridView(
        crossAxisCount: 4,
      )
    );
  }
}