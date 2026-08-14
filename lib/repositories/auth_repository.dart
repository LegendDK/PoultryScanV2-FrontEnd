import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _service = AuthService();

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) {
    return _service.login(
      email: email,
      password: password,
    );
  }

  Future<Map<String, dynamic>> googleLogin({
    required String idToken,
  }) {
    return _service.googleLogin(
      idToken: idToken,
    );
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {

    return await _service.register(
      name: name,
      email: email,
      password: password,
    );

  }

  Future<Map<String, dynamic>> me() {
    return _service.me();
  }

  Future<void> logout() {
    return _service.logout();
  }

  Future<bool> verifyOtp({
    required String email,
    required String otp,
    required String purpose,
  }) {
    return _service.verifyOtp(
      email: email,
      otp: otp,
      purpose: purpose,
    );
  }

  Future<bool> completeRegister({
    required String email,
    required String otp,
  }) {
    return _service.completeRegister(
      email: email,
      otp: otp,
    );
  }

  Future<bool> forgotPassword({
    required String email,
  }) {
    return _service.forgotPassword(
      email: email,
    );
  }

  Future<bool> resetPassword({
    required String email,
    required String otp,
    required String password,
  }) {
    return _service.resetPassword(
      email: email,
      otp: otp,
      password: password,
    );
  }

  Future<bool> resendOtp({
    required String email,
    required String purpose,
  }) {

    return _service.resendOtp(
      email: email,
      purpose: purpose,
    );

  }
}