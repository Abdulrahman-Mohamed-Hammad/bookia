import 'package:bookia/core/feature/Main/page/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:bookia/core/feature/authentication/ForgotPassword/page/forgotpassword.dart';

import 'package:bookia/core/feature/authentication/prsentation/Login/page/Login.dart';
import 'package:bookia/core/feature/authentication/prsentation/NewPassword/page/NewPassword.dart';
import 'package:bookia/core/feature/authentication/prsentation/Otp/page/otpScreen.dart';
import 'package:bookia/core/feature/authentication/prsentation/Sign%20up/page/signUpScreen.dart';

import 'package:bookia/core/feature/authentication/cubit/cubitAuthentication.dart';
import 'package:bookia/core/feature/authentication/prsentation/passswordChanged/page/passwordchaned.dart';
import 'package:bookia/core/feature/splash/splashScreen.dart';

class KRoutes {
  static String splash = "/";
  static String login = "/Login";
  static String catagory = "/catagory";
  static String signUp = "/signUP";
  static String forgotPassword = "/forgotPassword";
  static String otpScreen = "/otpScreen";
  static String newPassword = "/reset-password";
  static String passwordchaned = "/passwordchaned";
  static String home = "/home";
  static String main = "/main";

  static var routes = GoRouter(
    routes: [
      GoRoute(path: splash, builder: (context, state) => SplashScreen()),
      GoRoute(
        path: login,
        builder: (context, state) => BlocProvider<CubitAuthentication>(
          create: (context) => CubitAuthentication(),
          child: Login(),
        ),
      ),

      GoRoute(
        path: signUp,
        builder: (context, state) => BlocProvider<CubitAuthentication>(
          create: (context) => CubitAuthentication(),
          child: Signup(),
        ),
      ),
      GoRoute(
        path: forgotPassword,
        builder: (context, state) => BlocProvider<CubitAuthentication>(
          create: (context) => CubitAuthentication(),
          child: Forgotpassword(),
        ),
      ),
      GoRoute(
        path: otpScreen,
        builder: (context, state) => BlocProvider<CubitAuthentication>(
          create: (context) => CubitAuthentication(),
          child: Otpscreen(),
        ),
      ),
      GoRoute(
        path: "$newPassword/:otp",
        builder: (context, state) => BlocProvider(
          create: (context) => CubitAuthentication(),
          child: CreateNewPassword(otp: state.pathParameters["otp"]),
        ),
      ),
      GoRoute(
        path: passwordchaned,
        builder: (context, state) => BlocProvider(
          create: (context) => CubitAuthentication(),
          child: Passwordchaned(),
        ),
      ),
      GoRoute(path: main, builder: (context, state) => Main()),
    ],
  );
}

void push(BuildContext context, String screen) {
  context.push(screen);
}

void pushReplacement(BuildContext context, String screen) {
  context.pushReplacement(screen);
}

void pushReplacementUntil(BuildContext context, String screen) {
  context.go(screen);
}

void goNamed(BuildContext context, String screen, Map<String, dynamic> map) {
  context.goNamed(screen, queryParameters: map);
}

void pop(BuildContext context) {
  context.pop(context);
}
