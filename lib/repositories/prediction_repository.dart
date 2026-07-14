// import 'package:dio/dio.dart';
//
// import '../core/models/prediction.dart';
//
// import '../core/services/api_service.dart';
//
// class PredictionRepository {
//
//   final ApiService api = ApiService();
//
//   Future<PredictionModel> predict(
//       String imagePath) async {
//
//     FormData formData = FormData.fromMap({
//
//       "image":
//
//       await MultipartFile.fromFile(imagePath)
//
//     });
//
//     final response = await api.dio.post(
//
//         "/predict",
//
//         data: formData
//
//     );
//
//     return PredictionModel.fromJson(
//
//         response.data["data"]
//
//     );
//
//   }
//
// }

import 'package:dio/dio.dart';

import '../services/location_service.dart';
import '../models/prediction.dart';

import '../services/api_service.dart';

class PredictionRepository {

  final ApiService api = ApiService();

  Future<PredictionModel> predict(

      String imagePath) async {

    final position = await LocationService.getCurrentLocation();

    final address = await LocationService.getAddress(position);

    FormData formData = FormData.fromMap({

      "image": await MultipartFile.fromFile(imagePath),

      "latitude": position.latitude,

      "longitude": position.longitude,

      "address": address,

    });

    final response = await api.dio.post(

      "/predict",

      data: formData,

    );

    return PredictionModel.fromJson(

        response.data["data"]

    );

  }

}