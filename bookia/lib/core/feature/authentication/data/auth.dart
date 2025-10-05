import 'package:bookia/core/Api/dio.dart';

import 'package:bookia/core/feature/authentication/data/response_auth/response_auth.dart';

class AuthApi {
  static Future<ResponseAuth?> registerAndLogin(
    Model user,
    String path,
  ) async {
    try {
      var response = await Api.post(path: path, data: user.toJson());
      var result = ResponseAuth.fromJson(response?.data);
      return result;
    } catch (e) {
      return null;
    }
  }
}



abstract class Model{
  Map<String, dynamic> toJson();
}


class ModelNewPassword extends Model {
  int? code;
  String? newPassword;
  String? confirmPassword;


  ModelNewPassword({
    this.code,
    this.newPassword,
    this.confirmPassword
  });
@override
  Map<String, dynamic> toJson() {
    return {
      "verify_code": code,
      "new_password":newPassword,
       "new_password_confirmation": confirmPassword,


    };
  }
}


class ModelRegister extends Model {
  String? userName;
  String? email;
  String? password;
  String? confirmPassword;
  int? oTp;

  ModelRegister({
    this.userName,
    this.email,
    this.password,
    this.confirmPassword,this.oTp
  });
@override
  Map<String, dynamic> toJson() {
    return {
      "name": userName,
      "email": email,
      "password": password,
      "password_confirmation": confirmPassword,
      "verify_code" : oTp

    };
  }
}
