import 'package:tm_task/objectbox.g.dart';
import '../models/weather_models.dart';

@Entity()
class WeatherEntity {
  @Id()
  int id;
  String cityName;
  DateTime lastUpdatedAt;
  double temperatureC;
  String conditionLabel;
  double windSpeed;

  WeatherEntity({
    this.id = 0,
    required this.cityName,
    required this.lastUpdatedAt,
    required this.temperatureC,
    required this.conditionLabel,
    required this.windSpeed,
  });
}

class WeatherCache {
  Store? _store;
  Box<WeatherEntity>? _box;

  Future<void> init() async {
    if (_store != null) return;
    _store = await openStore();
    _box = _store!.box<WeatherEntity>();
  }

  Future<void> save(WeatherData data) async {
    await init();
    final entity = WeatherEntity(
      cityName: data.cityName,
      lastUpdatedAt: data.lastUpdatedAt,
      temperatureC: data.temperatureC,
      conditionLabel: data.conditionLabel,
      windSpeed: data.windSpeed,
    );
    _box!.removeAll();
    _box!.put(entity);
  }

  Future<WeatherData?> load() async {
    await init();
    final all = _box!.getAll();
    final entity = all.isEmpty ? null : all.last;
    if (entity == null) return null;
    return WeatherData(
      cityName: entity.cityName,
      lastUpdatedAt: entity.lastUpdatedAt,
      temperatureC: entity.temperatureC,
      conditionLabel: entity.conditionLabel,
      windSpeed: entity.windSpeed,
      fromCache: true,
    );
  }

  Future<void> clear() async {
    await init();
    _box!.removeAll();
  }
}
