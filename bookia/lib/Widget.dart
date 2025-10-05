import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:bookia/core/utils/ConstantColors.dart';
import 'package:bookia/core/utils/ConstantFonts.dart';

import 'package:bookia/core/utils/RegularExpression.dart';
import 'package:bookia/core/utils/screenWidthAndHeight.dart';

class CustomLightScreen extends StatelessWidget {
  const CustomLightScreen({
    super.key,
    required this.topPosition,
    required this.width,
    required this.height,
    this.rightPosition,
  });

  final double topPosition;
  final double? rightPosition;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: topPosition,
      right: rightPosition,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(blurRadius: KScreen.width + 100, color: Kcolors.yellow),
          ],
          borderRadius: BorderRadius.all(Radius.circular(180)),
          //color: Colors.amber,
        ),
      ),
    );
  }
}

class CustomTextFormFieldEmail extends StatelessWidget {
  const CustomTextFormFieldEmail({
    super.key,
    required this.hintText,

    this.controller,
    this.validator,
  });
  final String hintText;

  final TextEditingController? controller;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      inputFormatters: [
        FilteringTextInputFormatter.deny(KreglurExpression.denySpace),
      ],
      decoration: InputDecoration(
        enabledBorder: border(),
        focusedBorder: border(),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 20,
        ),

        hintText: hintText,
        fillColor: Kcolors.lightblue,
        filled: true,

        hintStyle: Kfont.BigFont(color: Kcolors.gray, fontSize: 15),
      ),
      validator: validator,

      onEditingComplete: () {
        FocusScope.of(context).nextFocus();
      },
    );
  }
}

class CustomTextFormFieldPassword extends StatelessWidget {
  const CustomTextFormFieldPassword({
    super.key,

    this.controller,

    required this.showPassword,
    required this.hintText,
    this.suffixIcon,
    this.validator,
  });
  final String hintText;

  final TextEditingController? controller;

  final Widget? suffixIcon;
  final bool showPassword;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      inputFormatters: [
        FilteringTextInputFormatter.deny(KreglurExpression.denySpace),
      ],
      decoration: InputDecoration(
        enabledBorder: border(),
        focusedBorder: border(),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
        suffixIcon: suffixIcon,

        hintText: hintText,
        hintStyle: Kfont.BigFont(color: Kcolors.gray, fontSize: 15),
        fillColor: Kcolors.lightblue,
        filled: true,
      ),
      validator: validator,
      obscureText: showPassword,
      textInputAction: TextInputAction.next,
      onFieldSubmitted: (value) {
        FocusScope.of(context).nextFocus();
      },
    );
  }
}

class CustomTextFormFieldVerificationCode extends StatelessWidget {
  const CustomTextFormFieldVerificationCode({
    super.key,
    this.controller,
    required this.borderStyle,
    required this.index,
    required this.listController,
    this.readOnly = false,
  });

  final int index;
  final bool readOnly;
  final TextEditingController? controller;

  final List<TextEditingController> listController;
  final dynamic borderStyle;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: listController[index],
      inputFormatters: [
        FilteringTextInputFormatter.deny(KreglurExpression.denySpace),
        LengthLimitingTextInputFormatter(1),
      ],
      decoration: InputDecoration(
        enabledBorder: borderStyle,
        focusedBorder: borderStyle,

        contentPadding: const EdgeInsets.symmetric(vertical: 17.5),
      ),
      // onTap: () {
      //   if(index > 0 && listController[index-1].text.length <2  ){

      //      FocusScope.of(context).;
      //      log("message");}

      // },
      onChanged: (value) {
        if (value.length == 1 && index < 5) {
          log("value  $value");
          FocusScope.of(context).nextFocus();
        } else if (index > 0 &&
            // listController[index - 1].text.isNotEmpty &&
            listController[index].text.length == 0) {
          listController[index].text = " ";
          index - 1 == 0
              ? listController[index - 1].text = ""
              : listController[index - 1].text = " ";
          FocusScope.of(context).previousFocus();
        }
      },

      enableInteractiveSelection: false,
      readOnly: readOnly,
      maxLines: 1,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      style: Kfont.BigFont(color: Kcolors.black, fontSize: 16),
    );
  }
}

class CustomClickableText extends StatelessWidget {
  const CustomClickableText({
    super.key,
    this.onTap,
    this.style,
    required this.text,
    required this.alignment,
    this.top,
    this.bottom,
  });
  final VoidCallback? onTap;
  final TextStyle? style;
  final String text;
  final AlignmentGeometry alignment;
  final double? top;
  final double? bottom;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: top ?? 0, bottom: bottom ?? 0),
      child: Align(
        alignment: alignment,
        child: InkWell(
          onTap: onTap,
          child: Text(text, style: style),
        ),
      ),
    );
  }
}

class SuffixIconPassword extends StatelessWidget {
  const SuffixIconPassword({super.key, required this.icon});
  final String icon;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: SvgPicture.asset(icon),
    );
  }
}

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({super.key, required this.text, this.onTap});
  final String text;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Align(
      child: ElevatedButton(
        onPressed: onTap,

        style: ElevatedButton.styleFrom(
          fixedSize: const Size(331, 56),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
          backgroundColor: Kcolors.yellow,
        ),
        child: Text(
          text,
          style: Kfont.BigFont(color: Kcolors.white, fontSize: 16),
        ),
      ),
    );
  }
}

class FocusNodeOFF extends StatelessWidget {
  const FocusNodeOFF({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: child,
    );
  }
}
