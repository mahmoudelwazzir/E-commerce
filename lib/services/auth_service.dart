import 'package:dio/dio.dart';
import 'package:e_commerce_api_with_token/models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<AuthModel> loginData({
    required String email,
    required String password,
  }) async  {
    try{
      Response response = await dio.post(
        "$baseUrl/auth/login",
        data: {
          "email" : email,
          "password" : password
        }
      );
      AuthModel model = AuthModel.fromJson(response.data);
      SharedPreferences preferences = await SharedPreferences.getInstance();
      await preferences.setString('token', model.data!['token']);
      return model;
    }
    on DioException catch(e){
      throw Exception(e);
    }
    catch(e){
      throw Exception(e);
    }
  }

  static Future<AuthModel> signUpData({
    required String name,
    required String email,
    required String password,
    required String phone
  }) async  {
    try{
      Response response = await dio.post(
        "$baseUrl/auth/register",
        data: {
          "name" : name,
          "email" : email,
          "password" : password,
          "phone" : phone
        }
      );
      AuthModel model = AuthModel.fromJson(response.data);
      SharedPreferences preferences = await SharedPreferences.getInstance();
      await preferences.setString('token', model.data!['token']);
      return model;
    }
    on DioException catch(e){
      throw Exception(e);
    }
    catch(e){
      throw Exception(e);
    }
  }
}