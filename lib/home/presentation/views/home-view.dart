import 'package:elevate/core/services/service-locator.dart';
import 'package:elevate/core/utils/layouts/adaptive-layouts.dart';
import 'package:elevate/core/utils/layouts/big-tablet-layout.dart';
import 'package:elevate/core/utils/layouts/mobile-layout.dart';
import 'package:elevate/core/utils/layouts/tablet-layout.dart';
import 'package:elevate/home/presentation/manager/cubits/product-cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProductCubit>()..getProducts(),
      child: AdaptiveLayout(
        mobileLayout: (context) => const MobileLayout(),
        tabletLayout: (context) => const TabletLayout(),
        bigTabletLayout: (context) => const BigTabletLayout()
      ),
    );
  }
}
