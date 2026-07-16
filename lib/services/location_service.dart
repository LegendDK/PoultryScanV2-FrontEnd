import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<Position> getCurrentLocation() async {

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception("GPS belum aktif");
    }

    LocationPermission permission =
    await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Permission ditolak");
    }

    return await Geolocator.getCurrentPosition();
  }

  static Future<String> getAddress(Position position) async {

    final places = await Geocoding().placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    final place = places.first;

    return "${place.subLocality}, ${place.locality}, ${place.administrativeArea}";
  }
}