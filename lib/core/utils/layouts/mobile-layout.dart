import 'package:elevate/home/presentation/widgets/custom-grid-view.dart';
import 'package:flutter/material.dart';

class MobileLayout extends StatefulWidget {
  const MobileLayout({super.key});

  @override
  State<MobileLayout> createState() => _MobileLayoutState();
}

class _MobileLayoutState extends State<MobileLayout> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomGridView(
        crossAxisCount: 2,
      )
    );
  }
}

