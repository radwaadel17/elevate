
import 'package:device_preview/device_preview.dart';
import 'package:elevate/core/services/bloc-observer.dart';
import 'package:elevate/core/services/service-locator.dart';
import 'package:elevate/home/presentation/views/home-view.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main(){
  setup();
  Bloc.observer = AppBlocObserver();
  runApp(
  DevicePreview(enabled: !kReleaseMode, builder: (context) =>ElevateTask()),
);

}
class ElevateTask extends StatelessWidget {
  const ElevateTask({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      // ignore: deprecated_member_use
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      home: HomeView(),
      theme: ThemeData(
       scaffoldBackgroundColor: Colors.white,
      )
    );
  }
}

