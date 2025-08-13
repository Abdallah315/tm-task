part of 'weather_cubit.dart';

@freezed
class WeatherState with _$WeatherState {
  const factory WeatherState.idle() = WeatherIdle;
  const factory WeatherState.loading() = WeatherLoading;
  const factory WeatherState.success(WeatherData data) = WeatherSuccess;
  const factory WeatherState.error(String message) = WeatherError;
}
