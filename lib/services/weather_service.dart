import 'package:dio/dio.dart';

import '../core/constants/api.dart';
import '../models/weather_model.dart';

class WeatherService {

  final Dio dio = Dio();

  Future<WeatherModel> getWeather(
      double lat,
      double lon,
      ) async {

    final response = await dio.get(
      "https://api.openweathermap.org/data/2.5/weather",
      queryParameters: {
        "lat": lat,
        "lon": lon,
        "appid": Api.weatherUrl,
        "units": "metric",
      },
    );

    print("DEBUG WEATHER RAW: ${response.data}");
    return WeatherModel.fromJson(response.data);
  }
}