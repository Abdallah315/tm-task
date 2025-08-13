class WeatherData {
  final String cityName;
  final DateTime lastUpdatedAt;
  final double temperatureC;
  final String conditionLabel;
  final double windSpeed;
  final bool fromCache;

  WeatherData({
    required this.cityName,
    required this.lastUpdatedAt,
    required this.temperatureC,
    required this.conditionLabel,
    required this.windSpeed,
    this.fromCache = false,
  });

  WeatherData copyWith({
    String? cityName,
    DateTime? lastUpdatedAt,
    double? temperatureC,
    String? conditionLabel,
    double? windSpeed,
    bool? fromCache,
  }) {
    return WeatherData(
      cityName: cityName ?? this.cityName,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      temperatureC: temperatureC ?? this.temperatureC,
      conditionLabel: conditionLabel ?? this.conditionLabel,
      windSpeed: windSpeed ?? this.windSpeed,
      fromCache: fromCache ?? this.fromCache,
    );
  }
}

class Coordinates {
  final double latitude;
  final double longitude;

  Coordinates({required this.latitude, required this.longitude});
}
