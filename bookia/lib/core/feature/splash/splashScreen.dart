import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:bookia/core/Routes/Routes.dart';
import 'package:bookia/core/utils/ConstantFonts.dart';
import 'package:bookia/core/utils/ConstantIcons.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const double fixedWidthBlur = 524;
  static const double fixedHeightBlur = 187;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      pushReplacement(context, KRoutes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent),

      body: Center(
        child: Column(
          spacing: 9,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(Kicons.logo),
            Text("Order Your Book Now!", style: Kfont.BigFont(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
