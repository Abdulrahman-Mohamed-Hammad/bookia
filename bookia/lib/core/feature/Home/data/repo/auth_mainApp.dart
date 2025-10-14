import 'dart:convert';
import 'dart:developer';

import 'package:bookia/core/Api/dio.dart';
import 'package:bookia/core/SharedPrefrences/shared_prefrences.dart';
import 'package:bookia/core/feature/Home/data/repo/response_slider/response_slider.dart';
import 'package:bookia/core/feature/authentication/data/response_auth/response_auth.dart';
import 'package:dio/dio.dart';

class AuthMainapp {
  static Future<ResponseSlider?> getSliderdata() async {
    try {
      var response = await Api.get(
        path: EndPont.slider,
        options: Options(
          headers: {
            "Authorization":
                " Bearer ${ResponseAuth.fromJson(json.decode(Pref.get(Pref.userKey))).data?.token}",
          },
        ),
      );

      log("Sccsess");
      return ResponseSlider.fromJson(response!.data);
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<List<Response?>?> getSliderdataAndBestSeller() async {
    try {
      var response = await Future.wait([
        Api.get(
          path: EndPont.slider,
          options: Options(
            headers: {
              "Authorization":
                  " Bearer ${ResponseAuth.fromJson(json.decode(Pref.get(Pref.userKey))).data?.token}",
            },
          ),
        ),
        Api.get(
          path: EndPont.bestSeller,
          options: Options(
            headers: {
              "Authorization":
                  " Bearer ${ResponseAuth.fromJson(json.decode(Pref.get(Pref.userKey))).data?.token}",
            },
          ),
        ),
      ]);

      log("Sccsess");
      return response;
    } catch (e) {
      log(e.toString());
      return null;
    }
  }
}
