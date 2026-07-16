class WeatherModel {
  final double temperature;
  final int humidity;
  final double windSpeed;
  final String city;

  WeatherModel({
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.city,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      temperature: (json["main"]["temp"] as num).toDouble(),
      humidity: json["main"]["humidity"],
      windSpeed: (json["wind"]["speed"] as num).toDouble() * 3.6,
      city: json["name"],
    );
  }
}