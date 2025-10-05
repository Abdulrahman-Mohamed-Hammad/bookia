import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:bookia/core/Routes/Routes.dart';
import 'package:bookia/core/utils/ConstantColors.dart';
import 'package:bookia/core/utils/ConstantFonts.dart';
import 'package:bookia/core/utils/ConstantIcons.dart';

class BottomNavigationBarText extends StatelessWidget {
  const BottomNavigationBarText({
    super.key,
    this.onTap,
    required this.text,
    required this.sText,
  });
  final VoidCallback? onTap;
  final String text;

  final String sText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 19),
      child: Row(
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: Kfont.BigFont(fontSize: 14, color: Kcolors.mainColor),
          ),
          InkWell(
            onTap: onTap,
            child: Text(
              sText,
              style: Kfont.BigFont(color: Kcolors.yellow, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class BackArrow extends StatelessWidget implements PreferredSizeWidget {
  const BackArrow({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      surfaceTintColor: Colors.transparent,
      backgroundColor: Kcolors.white,
      title: Padding(
        padding: const EdgeInsets.only(top: 11),
        child: GestureDetector(
          onTap: () => pop(context),
          child: SvgPicture.asset(Kicons.back),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
