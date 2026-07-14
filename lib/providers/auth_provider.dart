import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _repository = AuthRepository();

  UserModel? user;

  bool isLoading = false;

  bool get isLoggedIn => user != null;

  Future<bool> login({required String email, required String password}) async {
    isLoading = true;
    notifyListeners();

    try {
      final result = await _repository.login(email: email, password: password);

      user = UserModel.fromJson(result["data"]["user"]);

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;
      notifyListeners();

      return false;
    }
  }

  Future<void> loadUser() async {
    try {
      final result = await _repository.me();

      user = UserModel.fromJson(result["data"]);
    } catch (_) {
      user = null;
    }

    notifyListeners();
  }

  Future<void> logout() async {
    await _repository.logout();

    user = null;

    notifyListeners();
  }

  Future<bool> checkLogin() async {
    try {
      await loadUser();
      return user != null;
    } catch (_) {
      return false;
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      await _repository.register(name: name, email: email, password: password);

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;
      notifyListeners();

      return false;
    }
  }

  Future<bool> verifyOtp({
    required String email,
    required String otp,
    required String purpose,
  }) async {

    isLoading = true;
    notifyListeners();

    try {

      final success = await _repository.verifyOtp(
        email: email,
        otp: otp,
        purpose: purpose,
      );

      isLoading = false;
      notifyListeners();

      return success;

    } catch (_) {

      isLoading = false;
      notifyListeners();

      return false;

    }

  }
  Future<bool> completeRegister({
    required String email,
    required String otp,
  }) async {

    isLoading = true;
    notifyListeners();

    try {

      final success = await _repository.completeRegister(
        email: email,
        otp: otp,
      );

      isLoading = false;
      notifyListeners();

      return success;

    } catch (_) {

      isLoading = false;
      notifyListeners();

      return false;

    }

  }
  Future<bool> forgotPassword({
    required String email,
  }) async {

    isLoading = true;
    notifyListeners();

    try {

      final success = await _repository.forgotPassword(
        email: email,
      );

      isLoading = false;
      notifyListeners();

      return success;

    } catch (_) {

      isLoading = false;
      notifyListeners();

      return false;

    }

  }
  Future<bool> resetPassword({
    required String email,
    required String otp,
    required String password,
  }) async {

    isLoading = true;
    notifyListeners();

    try {

      final success = await _repository.resetPassword(
        email: email,
        otp: otp,
        password: password,
      );

      isLoading = false;
      notifyListeners();

      return success;

    } catch (_) {

      isLoading = false;
      notifyListeners();

      return false;

    }

  }

  Future<bool> resendOtp({
    required String email,
    required String purpose,
  }) async {

    try {

      return await _repository.resendOtp(
        email: email,
          purpose: purpose,
      );

    } catch (_) {

      return false;

    }

  }
}
