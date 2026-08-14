import 'package:dio/dio.dart';

import 'secure_storage_service.dart';
import '../../services/api_service.dart';

class AuthService {
  final ApiService _api = ApiService();
  final SecureStorageService _storage = SecureStorageService();

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final Response response = await _api.dio.post(
      "/login",
      data: {"email": email, "password": password},
    );

    await _storage.saveToken(response.data["data"]["token"]);

    return response.data;
  }

  Future<Map<String, dynamic>> googleLogin({
    required String idToken,
  }) async {
    final Response response = await _api.dio.post(
      "/google-login",
      data: {
        "id_token": idToken,
      },
    );

    await _storage.saveToken(
      response.data["data"]["token"],
    );

    return response.data;
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await _api.dio.post(
      "/register",

      data: {"name": name, "email": email, "password": password},
    );

    return response.data;
  }

  Future<Map<String, dynamic>> me() async {
    final Response response = await _api.dio.get("/me");

    return response.data;
  }

  Future<void> logout() async {
    await _storage.deleteToken();
  }

  Future<bool> verifyOtp({
    required String email,
    required String otp,
    required String purpose,
  }) async {

    final response = await _api.dio.post(

      "/verify-otp",

      data: {

        "email": email,

        "otp": otp,

        "purpose" : purpose,

      },

    );

    return response.data["success"] == true;
  }

  Future<bool> forgotPassword({
    required String email,
  }) async {

    final Response response = await _api.dio.post(

      "/forgot-password",

      data: {

        "email": email,

      },

    );

    return response.data["success"] == true;
  }

  Future<bool> completeRegister({
    required String email,
    required String otp,
  }) async {

    final Response response = await _api.dio.post(

      "/complete-register",

      data: {

        "email": email,

        "otp": otp,

      },

    );

    return response.data["success"] == true;
  }

  Future<bool> resetPassword({
    required String email,
    required String otp,
    required String password,
  }) async {

    final Response response = await _api.dio.post(

      "/reset-password",

      data: {

        "email": email,

        "otp": otp,

        "password": password,

      },

    );

    return response.data["success"] == true;
  }

  Future<bool> resendOtp({
    required String email,
    required String purpose,
  }) async {

    final Response response = await _api.dio.post(

      "/resend-otp",

      data: {

        "email": email,
        "purpose": purpose,

      },

    );

    return response.data["success"] == true;
  }
}
