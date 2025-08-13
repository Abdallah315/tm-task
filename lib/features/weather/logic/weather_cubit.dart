import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/models/weather_models.dart';
import '../data/repos/weather_repo.dart';
import 'package:tm_task/core/networking/api_result.dart';

part 'weather_state.dart';
part 'weather_cubit.freezed.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final WeatherRepo _repo;

  WeatherCubit(this._repo) : super(const WeatherState.idle());

  Future<void> loadByCity(String city) async {
    emit(const WeatherState.loading());
    final result = await _repo.getByCity(city);
    result.when(
      success: (data) => emit(WeatherState.success(data)),
      failure: (e) => emit(WeatherState.error(e.message ?? 'Unknown error')),
    );
  }

  Future<void> loadByCoordinates(
    double lat,
    double lng, {
    String fallbackCityName = 'Current Location',
  }) async {
    emit(const WeatherState.loading());
    final result = await _repo.getByCoordinates(
      Coordinates(latitude: lat, longitude: lng),
      fallbackCityName: fallbackCityName,
    );
    result.when(
      success: (data) => emit(WeatherState.success(data)),
      failure: (e) => emit(WeatherState.error(e.message ?? 'Unknown error')),
    );
  }

  Future<void> refreshLast(WeatherData current) async {
    // Refresh by city for simplicity
    await loadByCity(current.cityName);
  }

  Future<void> clearCache() async {
    await _repo.clearCache();
  }

  void init({String? cityArg, double? lat, double? lng}) {
    if (cityArg != null) {
      loadByCity(cityArg);
    } else if (lat != null && lng != null) {
      loadByCoordinates(lat, lng);
    } else {
      // already idle
    }
  }
}
