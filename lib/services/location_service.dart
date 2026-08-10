import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<Position?> getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        debugPrint("GPS is disabled.");
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return null;
      }

      if (permission == LocationPermission.deniedForever) return null;

      // Try last known location first for speed
      Position? lastKnown = await Geolocator.getLastKnownPosition();
      if (lastKnown != null) return lastKnown;

      // If no last known, get current with low accuracy for speed
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
        timeLimit: const Duration(seconds: 5),
      );
    } catch (e) {
      debugPrint("Error getting location: $e");
      return null;
    }
  }

  static Future<String> getAddress(Position? position) async {
    if (position == null) return "Lokasi tidak tersedia";
    try {
      final places = await Geocoding()
          .placemarkFromCoordinates(
            position.latitude,
            position.longitude,
          )
          .timeout(const Duration(seconds: 5));

      if (places.isEmpty) return "Lokasi tidak ditemukan";

      final place = places.first;
      return "${place.subLocality}, ${place.locality}, ${place.administrativeArea}";
    } catch (e) {
      debugPrint("Error getting address: $e");
      return "Lokasi tidak tersedia";
    }
  }
}
