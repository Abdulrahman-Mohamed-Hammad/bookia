import 'package:flutter/material.dart';

class Kcolors {
  static const mainColor = Color(0xFF2F2F2F);
  static const blue = Color(0XFF8391A1);
  static const secound = Color(0XFF6A707C);
  static const lightblue = Color(0XFFF7F8F9);
  static const border = Color(0XFFE8ECF4);
  static const gray = Color(0xFF8391A1);
  static const lightGray = Color(0xFFD1D1D1);
  static const yellow = Color(0xFFBFA054);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
}

OutlineInputBorder mainborder({double width = 3}) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(5),
  borderSide: BorderSide(width: width, color: Kcolors.lightGray),
);
OutlineInputBorder isValid({double width = 3}) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(5),
  borderSide: BorderSide(width: 3, color: Kcolors.yellow),
);

OutlineInputBorder notValid({double width = 3}) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(5),
  borderSide: BorderSide(width: 3, color: Kcolors.black),
);

OutlineInputBorder border({double width = 1}) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(8),
  borderSide: BorderSide(width: width, color: Kcolors.border),
);
