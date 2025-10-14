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

class CreateNewPassword extends StatelessWidget {
  const CreateNewPassword({super.key, required this.otp});
  final String? otp;

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<CubitAuthentication>();
    return FocusNodeOFF(
      child: Scaffold(
        appBar: BackArrow(),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Create new password", style: Kfont.BigFont(fontSize: 30)),
                const Gap(10),
                Text(
                  "Your new password must be unique from those previously used.",
                  style: Kfont.BigFont(fontSize: 16, color: Kcolors.gray),
                ),
                const Gap(30),
                CustomTextFormFieldPassword(
                  hintText: "New Password",
                  controller: cubit.password.controller,
                  showPassword: !cubit.password.showpassword,
                ),
                const Gap(15),
                CustomTextFormFieldPassword(
                  hintText: "Confirm Password",
                  controller: cubit.confirmPassword.controller,
                  showPassword: !cubit.password.showpassword,
                ),
                const Gap(38),
                BlocListener<CubitAuthentication, StateScreen>(
                  listener: (context, state) {
                    if (state is Loading) {
                      customDialog(context);
                    } else if (state is Finish) {
                      pop(context);
                      customSnackbar(context, state.correct!);
                      pushReplacementUntil(context, KRoutes.passwordchaned);
                    } else if (state is Error) {
                      pop(context);
                      customSnackbar(context, state.error!);
                    }
                  },
                  child: CustomElevatedButton(
                    text: "Reset Password $otp",
                    onTap: () {
                      cubit.onRegisterAndLogin(
                        path: EndPont.resetPassword,
                        user: ModelNewPassword(
                          code: int.parse(otp!),
                          newPassword: cubit.password.controller.text,
                          confirmPassword:
                              cubit.confirmPassword.controller.text,
                        ),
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
