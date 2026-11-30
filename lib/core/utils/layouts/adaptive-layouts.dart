import 'package:elevate/core/utils/size-config.dart';
import 'package:flutter/material.dart';

class AdaptiveLayout extends StatelessWidget {
  const AdaptiveLayout({
    super.key,
    required this.mobileLayout,
    required this.tabletLayout,
  });
  final WidgetBuilder mobileLayout, tabletLayout;
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth < SizeConfig.mobile) {
          return mobileLayout(context);
        } else {
          return tabletLayout(context);
        } 
      },
    );
  }
}