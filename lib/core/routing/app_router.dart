import 'package:flutter/material.dart';
import 'package:tm_task/core/routing/routes.dart';
import 'package:tm_task/features/weather/ui/city_picker_screen.dart';
import 'package:tm_task/features/weather/ui/permission_gate_screen.dart';
import 'package:tm_task/features/weather/ui/weather_home_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.permissionGate:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const PermissionGateScreen(),
        );
      case Routes.weatherHome:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const WeatherHomeScreen(),
        );
      case Routes.cityPicker:
        return MaterialPageRoute(
          settings: settings,
          fullscreenDialog: true,
          builder: (_) => const CityPickerScreen(),
        );
      default:
        return null;
    }
  }
}
