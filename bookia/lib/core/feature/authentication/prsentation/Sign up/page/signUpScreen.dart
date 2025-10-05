import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gap/gap.dart';
import 'package:bookia/Widget.dart';
import 'package:bookia/core/Api/dio.dart';
import 'package:bookia/core/Routes/Routes.dart';

import 'package:bookia/core/feature/authentication/cubit/state.dart';
import 'package:bookia/core/feature/authentication/data/auth.dart';

import 'package:bookia/core/feature/authentication/prsentation/Login/page/Login.dart';
import 'package:bookia/core/feature/authentication/cubit/cubitAuthentication.dart';
import 'package:bookia/core/feature/authentication/widget/authonticationWidget.dart';

import 'package:bookia/core/utils/ConstantFonts.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<CubitAuthentication>();
    return FocusNodeOFF(
      child: Scaffold(
        appBar: BackArrow(),
        bottomNavigationBar: BottomNavigationBarText(
          text: "Already have an account?",
          sText: "Login Now",
          onTap: () => pushReplacement(context, KRoutes.login),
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
                    "Hello! Register to get started",
                    style: Kfont.BigFont(fontSize: 30),
                  ),
                  const Gap(33),
                  CustomTextFormFieldEmail(
                    hintText: "Username",
                    controller: cubit.userName.controller,
                    validator: check("Invalid userName"),
                  ),
                  const Gap(11),
                  CustomTextFormFieldEmail(
                    hintText: "Email",
                    controller: cubit.email.controller,
                    validator: check("Invalid Email"),
                  ),

                  const Gap(11),

                  CustomTextFormFieldPassword(
                    hintText: "Password",
                    controller: cubit.password.controller,
                    validator: check("Invalid password"),

                    suffixIcon: null,
                    showPassword: !cubit.password.showpassword,
                  ),
                  const Gap(11),

                  CustomTextFormFieldPassword(
                    hintText: "Confirm password",
                    controller: cubit.confirmPassword.controller,
                    validator: check("Invalid ConfirmPassword"),
                    suffixIcon: null,
                    showPassword: !cubit.password.showpassword,
                  ),
                  const Gap(30),
                  BlocListener<CubitAuthentication, StateScreen>(
                    listener: (context, state) async {
                                          if (state is Loading) {
                        customDialog(context);
                      } else if (state is Finish) {
                        pop(context);
                        customSnackbar(context, state.correct!);
                        pushReplacementUntil(context, KRoutes.login);
                      }
                      else if(state is Error){
                         pop(context);
                          customSnackbar(context, state.error!);
                      }
                    },
                    child: CustomElevatedButton(
                      text: "Register",
                      onTap: () {
                        if (cubit.formKey.currentState!.validate()) {
                          cubit.onRegisterAndLogin(
                            user: ModelRegister(
                              userName: cubit.userName.controller.text,
                              email: cubit.email.controller.text,
                              password: cubit.password.controller.text,
                              confirmPassword:cubit.confirmPassword.controller.text,
                            ),
                            path: EndPont.register,
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
