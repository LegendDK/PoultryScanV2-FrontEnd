import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class PendingAuthService {
  static const _storage = FlutterSecureStorage();

  static const _key = "pending_auth";

  static Future<void> save({
    required String email,
    required String purpose,
  }) async {
    await _storage.write(
      key: _key,
      value: jsonEncode({
        "email": email,
        "purpose": purpose,
      }),
    );
  }

  static Future<Map<String, dynamic>?> get() async {
    final data = await _storage.read(key: _key);

    if (data == null) return null;

    return jsonDecode(data);
  }

  static Future<void> clear() async {
    await _storage.delete(key: _key);
  }
}