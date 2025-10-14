import 'package:dio/dio.dart';

class EndPont {
  static const String register = "/register";
  static const String login = "/login";
  static const String forgotPassword = "/forget-password";
  static const String otpCode = "/check-forget-password";
  static const String resetPassword = "/reset-password";
  static const String slider = "/sliders";
  static const String bestSeller = "/products-bestseller";
}

class Api {
  static late final Dio dio;
  static const String baseUrl = "https://codingarabic.online/api";

  static void init() {
    dio = Dio(BaseOptions(baseUrl: baseUrl));
  }

  static Future<Response<dynamic>?> post({
    required String path,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    void Function(int, int)? onSendProgress,
    void Function(int, int)? onReceiveProgress,
  }) async {
    var response = await dio.post(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return response;
  }

  static Future<Response<dynamic>?> get({
    required String path,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,

    void Function(int, int)? onReceiveProgress,
  }) async {
    var response = await dio.get(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
    return response;
  }
}
