import 'package:flutter/material.dart';

import '../models/weather_model.dart';
import '../services/location_service.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {

  final WeatherService _service = WeatherService();

  WeatherModel? weather;

  bool loading = false;

  Future<void> loadWeather() async {

    loading = true;
    notifyListeners();

    final position = await LocationService.getCurrentLocation();
    print("DEBUG WEATHER: Lat: ${position.latitude}, Lon: ${position.longitude}");

    weather = await _service.getWeather(
      position.latitude,
      position.longitude,
    );
    
    if (weather != null) {
      print("DEBUG WEATHER: Success fetch weather for ${weather!.city}");
      print("DEBUG WEATHER: Temp: ${weather!.temperature}, Hum: ${weather!.humidity}, Wind: ${weather!.windSpeed}");
    } else {
      print("DEBUG WEATHER: Weather data is null");
    }

    loading = false;
    notifyListeners();
  }

}