import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:bookia/Widget.dart';
import 'package:bookia/core/Routes/Routes.dart';
import 'package:bookia/core/utils/ConstantColors.dart';
import 'package:bookia/core/utils/ConstantFonts.dart';
import 'package:bookia/core/utils/ConstantIcons.dart';

class Passwordchaned extends StatelessWidget {
  const Passwordchaned({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Gap(35),
            SvgPicture.asset(Kicons.passwordChanged),
            const Gap(35),
            Text("Password Changed!", style: Kfont.BigFont(fontSize: 26)),
            const Gap(3),
            Text(
              "Your password has been changed\n successfully.",
              style: Kfont.BigFont(fontSize: 15, color: Kcolors.blue),
              textAlign: TextAlign.center,
            ),
            const Gap(35),
            CustomElevatedButton(
              text: "Back to Login",
              onTap: () {
                pushReplacementUntil(context, KRoutes.login);
              },
            ),
          ],
        ),
      ),
    );
  }
}
