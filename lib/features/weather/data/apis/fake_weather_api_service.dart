import 'dart:async';

import '../models/weather_models.dart';

class FakeWeatherService {
  final bool enableDelay;
  final Duration delay;

  FakeWeatherService({this.enableDelay = true, Duration? delay})
    : delay = delay ?? const Duration(seconds: 2);

  Future<WeatherData> fetchByCity(String cityName) async {
    if (enableDelay) await Future.delayed(delay);
    final seed = cityName.toLowerCase();
    return _generate(seed, cityName: cityName);
  }

  Future<WeatherData> fetchByCoordinates(
    Coordinates coords, {
    String fallbackCityName = 'Current Location',
  }) async {
    if (enableDelay) await Future.delayed(delay);
    final seed =
        '${coords.latitude.toStringAsFixed(2)},${coords.longitude.toStringAsFixed(2)}';
    return _generate(seed, cityName: fallbackCityName);
  }

  WeatherData _generate(String seed, {required String cityName}) {
    final hash = seed.codeUnits.fold<int>(
      0,
      (p, e) => (p * 31 + e) & 0x7fffffff,
    );
    final temp = 10 + (hash % 250) / 10.0; // 10.0°C .. 35.0°C
    final wind = 1 + (hash % 80) / 10.0; // 1.0 .. 9.0 m/s
    final conditions = ['Sunny', 'Partly Cloudy', 'Cloudy', 'Rain', 'Windy'];
    final condition = conditions[hash % conditions.length];
    return WeatherData(
      cityName: cityName,
      lastUpdatedAt: DateTime.now(),
      temperatureC: double.parse(temp.toStringAsFixed(1)),
      conditionLabel: condition,
      windSpeed: double.parse(wind.toStringAsFixed(1)),
    );
  }
}
