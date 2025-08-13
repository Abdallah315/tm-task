import 'package:get_it/get_it.dart';
import 'package:tm_task/features/weather/data/repos/weather_repo.dart';
import 'package:tm_task/features/weather/data/apis/fake_weather_api_service.dart';
import 'package:tm_task/features/weather/data/storage/weather_cache.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // Weather feature
  getIt.registerLazySingleton<FakeWeatherService>(
    () => FakeWeatherService(enableDelay: true),
  );
  getIt.registerLazySingleton<WeatherCache>(() => WeatherCache());
  getIt.registerLazySingleton<WeatherRepo>(
    () => WeatherRepo(getIt<FakeWeatherService>(), getIt<WeatherCache>()),
  );
}
