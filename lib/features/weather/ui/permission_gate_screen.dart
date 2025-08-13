import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tm_task/core/helpers/extensions.dart';
import 'package:tm_task/core/routing/routes.dart';

class PermissionGateScreen extends StatefulWidget {
  const PermissionGateScreen({super.key});

  @override
  State<PermissionGateScreen> createState() => _PermissionGateScreenState();
}

class _PermissionGateScreenState extends State<PermissionGateScreen> {
  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _goToCityPicker();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _goToCityPicker();
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _goToCityPicker();
      return;
    }

    // Granted
    await _navigateToHomeWithGPS();
  }

  Future<void> _navigateToHomeWithGPS() async {
    final position = await Geolocator.getCurrentPosition();
    if (!mounted) return;
    context.pushReplacementNamed(
      Routes.weatherHome,
      arguments: {'lat': position.latitude, 'lng': position.longitude},
    );
  }

  void _goToCityPicker() {
    context.pushReplacementNamed(Routes.cityPicker);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
