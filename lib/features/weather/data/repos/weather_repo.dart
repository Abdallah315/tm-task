import 'package:tm_task/core/networking/api_error_handler.dart';
import 'package:tm_task/core/networking/api_result.dart';

import '../models/weather_models.dart';
import '../apis/fake_weather_api_service.dart';
import '../storage/weather_cache.dart';

class WeatherRepo {
  final FakeWeatherService _service;
  final WeatherCache _cache;

  WeatherRepo(this._service, this._cache);

  Future<ApiResult<WeatherData>> getByCity(String city) async {
    try {
      final data = await _service.fetchByCity(city);
      try {
        await _cache.save(data);
      } catch (_) {}
      return ApiResult.success(data);
    } catch (error) {
      try {
        final cached = await _cache.load();
        if (cached != null) return ApiResult.success(cached);
      } catch (_) {}
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<WeatherData>> getByCoordinates(
    Coordinates coords, {
    String fallbackCityName = 'Current Location',
  }) async {
    try {
      final data = await _service.fetchByCoordinates(
        coords,
        fallbackCityName: fallbackCityName,
      );
      try {
        await _cache.save(data);
      } catch (_) {}
      return ApiResult.success(data);
    } catch (error) {
      try {
        final cached = await _cache.load();
        if (cached != null) return ApiResult.success(cached);
      } catch (_) {}
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<void> clearCache() => _cache.clear();
}
