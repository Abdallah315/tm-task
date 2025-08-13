import 'package:flutter/material.dart';
import 'package:tm_task/my_app.dart';

import 'core/di/dependency_injection.dart';
import 'core/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupGetIt();
  // To fix texts being hidden bug in flutter_screenutil in release mode.
  runApp(MyApp(appRouter: AppRouter()));
}
