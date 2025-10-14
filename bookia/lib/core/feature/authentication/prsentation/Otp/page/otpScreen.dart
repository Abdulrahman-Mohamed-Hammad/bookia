import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gap/gap.dart';
import 'package:bookia/Widget.dart';
import 'package:bookia/core/Api/dio.dart';
import 'package:bookia/core/Routes/Routes.dart';
import 'package:bookia/core/feature/authentication/cubit/cubitAuthentication.dart';
import 'package:bookia/core/feature/authentication/cubit/state.dart';
import 'package:bookia/core/feature/authentication/data/auth.dart';
import 'package:bookia/core/feature/authentication/prsentation/Login/page/Login.dart';
import 'package:bookia/core/feature/authentication/widget/authonticationWidget.dart';

import 'package:bookia/core/utils/ConstantColors.dart';
import 'package:bookia/core/utils/ConstantFonts.dart';
import 'package:pinput/pinput.dart';

class Otpscreen extends StatelessWidget {
  const Otpscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<CubitAuthentication>();
    return FocusNodeOFF(
      child: Scaffold(
        appBar: BackArrow(),
        bottomNavigationBar: BottomNavigationBarText(
          text: "Didn’t received code?",
          sText: "Resend",
          onTap: () {},
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
            child: Form(
              key: cubit.formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("OTP Verification", style: Kfont.BigFont(fontSize: 30)),
                  const Gap(10),
                  Text(
                    "Enter the verification code we just sent on your email address.",
                    style: Kfont.BigFont(fontSize: 16, color: Kcolors.gray),
                  ),
                  const Gap(30),
                  Center(
                    child: Pinput(
                      length: 6,
                      controller: cubit.oTp.controller,
                      validator: (value) {
                        if (value!.length == 6) {
                          return null;
                        }
                        return "Invalid";
                      },
                    ),
                  ),
                  const Gap(38),
                  BlocListener<CubitAuthentication, StateScreen>(
                    listener: (context, state) {
                      if (state is Loading) {
                        customDialog(context);
                      } else if (state is Finish) {
                        String otp = cubit.oTp.controller.text;
                        pop(context);
                        log(cubit.oTp.controller.text);
                        customSnackbar(context, state.correct!);
                        log(
                          "${KRoutes.newPassword}/${cubit.oTp.controller.text}",
                        );
                        pushReplacement(context, "${KRoutes.newPassword}/$otp");
                      } else if (state is Error) {
                        pop(context);
                        customSnackbar(context, state.error!);
                      }
                    },
                    child: CustomElevatedButton(
                      text: "Verify",
                      onTap: () {
                        if (cubit.formKey.currentState!.validate()) {
                          cubit.onRegisterAndLogin(
                            path: EndPont.otpCode,
                            user: ModelRegister(
                              email: cubit.email.controller.text,
                              oTp: int.parse(cubit.oTp.controller.text),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  const Gap(50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
