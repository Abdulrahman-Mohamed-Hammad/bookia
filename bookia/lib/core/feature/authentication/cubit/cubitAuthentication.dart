import 'dart:convert';

import 'package:bookia/core/SharedPrefrences/shared_prefrences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:bookia/core/feature/authentication/cubit/state.dart';
import 'package:bookia/core/feature/authentication/data/auth.dart';
import 'package:bookia/core/utils/ConstantColors.dart';

import 'package:bookia/core/utils/RegularExpression.dart';

class CubitAuthentication extends Cubit<StateScreen> {
  ModelTextFormField userName = ModelTextFormField();
  ModelTextFormField email = ModelTextFormField();
  ModelTextFormField password = ModelTextFormField();
  ModelTextFormField confirmPassword = ModelTextFormField();
  ModelTextFormField oTp = ModelTextFormField();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  CubitAuthentication() : super(InitialState()) {}

  void onRegisterAndLogin({required String path, required Model user}) async {
    emit(Loading());
    var response = await AuthApi.registerAndLogin(user, path);

    if (response?.status == 201 || response?.status == 200) {
      response?.status == 200
          ? Pref.postString(Pref.userKey, json.encode(response!.toJson()))
          : null;
      emit(Finish(correct: "Success"));
    } else {
      emit(Error(error: "Invalid"));
    }
  }
}

class ModelTextFormField {
  var controller = TextEditingController();
  bool isValid = false;

  Color colorTextForm;
  Widget? suffixIcon;
  final RegExp regExp = KreglurExpression.email;
  bool showpassword = false;
  ModelTextFormField({
    OutlineInputBorder? borderStyle,
    this.colorTextForm = Kcolors.lightGray,
    this.suffixIcon,
  }) {}

  void copyWith({Widget? suffixIcon, Color? colorTextForm, bool? isValid}) {
    this.suffixIcon = suffixIcon ?? this.suffixIcon;
    this.colorTextForm = colorTextForm ?? this.colorTextForm;
    this.isValid = isValid ?? this.isValid;
  }
}
