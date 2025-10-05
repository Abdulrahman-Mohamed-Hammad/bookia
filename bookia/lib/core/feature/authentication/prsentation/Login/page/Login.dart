import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:bookia/Widget.dart';
import 'package:bookia/core/Api/dio.dart';
import 'package:bookia/core/Routes/Routes.dart';
import 'package:bookia/core/feature/authentication/cubit/cubitAuthentication.dart';
import 'package:bookia/core/feature/authentication/cubit/state.dart';
import 'package:bookia/core/feature/authentication/data/auth.dart';
import 'package:bookia/core/feature/authentication/widget/authonticationWidget.dart';

import 'package:bookia/core/utils/ConstantColors.dart';
import 'package:bookia/core/utils/ConstantFonts.dart';
import 'package:bookia/core/utils/ConstantIcons.dart';

const double fixedHeightBlur = 290;

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<CubitAuthentication>();
    return FocusNodeOFF(
      child: Scaffold(
        appBar: BackArrow(),
        bottomNavigationBar: BottomNavigationBarText(
          text: "Don’t have an account?",
          sText: "Register Now",
          onTap: () => pushReplacementUntil(context, KRoutes.signUp),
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
                  Text(
                    "Welcome back! Glad\n to see you, Again!",
                    style: Kfont.BigFont(fontSize: 30),
                  ),
                  const Gap(33),
                  CustomTextFormFieldEmail(
                    hintText: "Enter your email",
                    controller: cubit.email.controller,
                    validator: check("Invalid Email"),
                  ),

                  const Gap(15),
                  CustomTextFormFieldPassword(
                    hintText: "Enter your password",
                    controller: cubit.password.controller,
                    validator: check("Invalid Password"),
                    suffixIcon: InkWell(
                      onTap: () {},

                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [SvgPicture.asset(Kicons.openEyeSvg)],
                      ),
                    ),
                    showPassword: !cubit.password.showpassword,
                  ),

                  CustomClickableText(
                    text: "Forgot Password?",
                    style: Kfont.BigFont(fontSize: 14, color: Kcolors.secound),
                    alignment: Alignment.centerRight,
                    top: 13,
                    bottom: 30,
                    onTap: () {
                      push(context, KRoutes.forgotPassword);
                    },
                  ),

                  BlocListener<CubitAuthentication, StateScreen>(
                    listener: (context, state) {
                                          if (state is Loading) {
                        customDialog(context);
                      } else if (state is Finish) {
                        pop(context);
                        customSnackbar(context, state.correct!);
                        // pushReplacementUntil(context, KRoutes.newPassword);
                      }
                      else if(state is Error){
                         pop(context);
                          customSnackbar(context, state.error!);
                      }
                    },
                    child: CustomElevatedButton(
                      text: "Login",
                      onTap: () {
                        if (cubit.formKey.currentState!.validate()) {
                          cubit.onRegisterAndLogin(
                            user: ModelRegister(
                              email: cubit.email.controller.text,
                              password: cubit.password.controller.text,
                            ),
                            path: EndPont.login,
                          );
                        }
                      },
                    ),
                  ),

                  const Gap(34),

                  Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 47),
                        child: Text(
                          "Or",
                          style: Kfont.BigFont(
                            fontSize: 14,
                            color: Kcolors.gray,
                          ),
                        ),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  const Gap(30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String? Function(String?)? check(String text) {
  return (value) {
    if (value!.isEmpty) {
      return text;
    }
    return null;
  };
}

void customSnackbar(BuildContext context, String text) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Center(child: Text(text))));
}

void customDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return Center(child: CircularProgressIndicator());
    },
  );
}
