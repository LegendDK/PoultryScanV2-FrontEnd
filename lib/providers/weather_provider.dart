import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../models/weather_model.dart';
import '../services/location_service.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _service = WeatherService();

  WeatherModel? weather;
  bool loading = false;

  Future<void> loadWeather() async {
    try {
      loading = true;
      notifyListeners();

      final Position? position = await LocationService.getCurrentLocation();
      
      if (position != null) {
        debugPrint("DEBUG WEATHER: Lat: ${position.latitude}, Lon: ${position.longitude}");

        weather = await _service.getWeather(
          position.latitude,
          position.longitude,
        );
        
        if (weather != null) {
          debugPrint("DEBUG WEATHER: Success fetch weather for ${weather!.city}");
        }
      } else {
        debugPrint("DEBUG WEATHER: Position is null, skipping weather fetch");
      }
    } catch (e) {
      debugPrint("ERROR WEATHER: $e");
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
