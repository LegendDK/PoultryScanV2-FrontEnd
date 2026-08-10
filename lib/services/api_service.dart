// import 'package:dio/dio.dart';
// import 'package:poultryscan/core/models/prediction.dart';
//
// import '../constants/api.dart';
//
// class ApiService {
//   late Dio dio;
//
//   ApiService() {
//     dio = Dio(
//       BaseOptions(baseUrl: Api.baseUrl, headers: {"x-api-key": Api.apiKey}),
//     );
//   }
// }

import 'package:dio/dio.dart';

import 'secure_storage_service.dart';
import '../core/constants/api.dart';

class ApiService {
  late final Dio dio;
  final storage = SecureStorageService();

  ApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: Api.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 60), // Increased to 60s for AI processing
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {

          final token = await storage.getToken();

          if (token != null) {
            options.headers["Authorization"] =
            "Bearer $token";
          }

          handler.next(options);
        },

        onError: (error, handler) {
          if (error.response?.statusCode == 401) {
            // nanti bisa diarahkan logout
          }

          handler.next(error);
        },

      ),
    );
  }
}
