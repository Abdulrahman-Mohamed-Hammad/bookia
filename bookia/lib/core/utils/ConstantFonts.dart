import 'package:flutter/widgets.dart';
import 'package:bookia/core/utils/ConstantColors.dart';

class Kfont {
  static const mainFont = "DMSerifDisplay";

  static TextStyle BigFont({
    Color color = Kcolors.mainColor,
    double fontSize = 36,
  }) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      fontFamily: mainFont,
    );
  }
}
