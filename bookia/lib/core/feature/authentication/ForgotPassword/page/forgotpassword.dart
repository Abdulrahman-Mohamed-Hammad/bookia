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

class Forgotpassword extends StatelessWidget {
  const Forgotpassword({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<CubitAuthentication>();
    return FocusNodeOFF(
      child: Scaffold(
        appBar: BackArrow(),
        bottomNavigationBar: BottomNavigationBarText(
          text: "Remember Password?",
          sText: "Login",
          onTap: () => pushReplacement(context, KRoutes.login),
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Forgot Password?", style: Kfont.BigFont(fontSize: 30)),
                const Gap(10),
                Text(
                  "Don't worry! It occurs. Please enter the email address linked with your account.",
                  style: Kfont.BigFont(fontSize: 16, color: Kcolors.gray),
                ),
                const Gap(30),
                CustomTextFormFieldEmail(
                  hintText: "Enter your email",
                  controller: cubit.email.controller,
                ),
                const Gap(38),
                BlocListener<CubitAuthentication, StateScreen>(
                  listener: (context, state) {
                    if (state is Loading) {
                      customDialog(context);
                    } else if (state is Finish) {
                      pop(context);
                      customSnackbar(context, state.correct!);
                      push(context, KRoutes.otpScreen);
                    } else if (state is Error) {
                      pop(context);
                      customSnackbar(context, state.error!);
                    }
                  },
                  child: CustomElevatedButton(
                    text: "Send Code",
                    onTap: () {
                      cubit.onRegisterAndLogin(
                        path: EndPont.forgotPassword,
                        user: ModelRegister(email: cubit.email.controller.text),
                      );
                    },
                  ),
                ),
                const Gap(50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
