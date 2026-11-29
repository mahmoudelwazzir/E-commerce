import 'package:e_commerce_api_with_token/models/auth_model.dart';
import 'package:e_commerce_api_with_token/services/auth_service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;

  Future<bool> logInDataProvider({
    required String email,
    required String password,
  }) async {
    final tempModel = await AuthService.loginData(
      email: email,
      password: password,
    );
    authModel = tempModel;
    return tempModel.status;
  }

  Future<bool> signUpDataProvider({
    required String name,
    required String email,
    required String password,
    required String phone
  }) async {
    final tempModel = await AuthService.signUpData(
      name: name,
      email: email,
      password: password,
      phone: phone
    );
    authModel = tempModel;
    return tempModel.status;
  }
}
