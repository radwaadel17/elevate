import 'package:elevate/home/presentation/widgets/custom-grid-view.dart';
import 'package:flutter/material.dart';

class TabletLayout extends StatelessWidget {
  const TabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: CustomGridView(
        crossAxisCount: 3,
      )
    );
  }
}