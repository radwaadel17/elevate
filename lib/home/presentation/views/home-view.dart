import 'package:elevate/core/utils/layouts/adaptive-layouts.dart';
import 'package:elevate/core/utils/layouts/mobile-layout.dart';
import 'package:elevate/core/utils/layouts/tablet-layout.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobileLayout: (context) => const MobileLayout(),
      tabletLayout: (context) => const TabletLayout(),
    );
  }
}
