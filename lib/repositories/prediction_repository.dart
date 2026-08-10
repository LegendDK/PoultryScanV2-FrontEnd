import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

import '../models/prediction.dart';
import '../services/api_service.dart';
import '../services/location_service.dart';

class PredictionRepository {
  final ApiService api = ApiService();

  Future<PredictionModel> predict(String imagePath) async {
    Position? position;
    String address = "Lokasi tidak tersedia";

    try {
      position = await LocationService.getCurrentLocation();
      address = await LocationService.getAddress(position);
    } catch (e) {
      debugPrint("Lokasi gagal diperoleh: $e");
    }

    try {
      FormData formData = FormData.fromMap({
        "image": await MultipartFile.fromFile(imagePath),
        "latitude": position?.latitude ?? 0.0,
        "longitude": position?.longitude ?? 0.0,
        "address": address,
      });

      final response = await api.dio.post(
        "/predict",
        data: formData,
      );

      if (response.data != null) {
        debugPrint(response.data.toString());

        return PredictionModel.fromJson(response.data);
      }

      throw Exception("Format respons server tidak valid");
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception("Server AI tidak merespons (Timeout).");
      }

      if (e.type == DioExceptionType.connectionError) {
        throw Exception("Periksa koneksi internet atau server.");
      }
      
      if (e.response?.statusCode == 404) {
        throw Exception("Chicken feces not detected");
      }

      throw Exception(
          e.response?.data["message"] ??
              e.message ??
              "Terjadi kesalahan pada server."
      );
    } catch (e) {
      throw Exception("Terjadi kesalahan sistem: $e");
    }
  }
}
