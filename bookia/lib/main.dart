import 'package:bookia/core/SharedPrefrences/shared_prefrences.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:bookia/core/Routes/Routes.dart';
import 'package:bookia/core/Api/dio.dart';
import 'package:bookia/core/utils/ConstantColors.dart';
import 'package:bookia/core/utils/screenWidthAndHeight.dart';
import 'package:device_preview/device_preview.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Pref.init();
  Api.init();
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    KScreen.height = MediaQuery.of(context).size.height;
    KScreen.width = MediaQuery.of(context).size.width;
    return MaterialApp.router(
      routerConfig: KRoutes.routes,
      theme: ThemeData(
        scaffoldBackgroundColor: Kcolors.white,
        fontFamily: "DMSerifDisplay",
      ),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(boldText: false, textScaleFactor: 1),
          child: child!,
        );
      },
    );
  }
}
