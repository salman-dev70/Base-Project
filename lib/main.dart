import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'common/dependency_initializer/auth_shared_binding_initializer.dart';
import 'common/routes/app_routes.dart';
import 'common/routes/route_names.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025 on 2:00 pm
All rights are reserved for this project.
 */

void main() {
  // Initialize shared dependencies as soon as the app starts
  WidgetsFlutterBinding.ensureInitialized();
  DependencyInitializer.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: AppRoutes.appRoutes(),
      initialRoute: RouteNames.loginScreen,
    );
  }
}
