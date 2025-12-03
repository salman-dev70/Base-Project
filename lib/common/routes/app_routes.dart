import 'package:base_project_flutter_getx/common/routes/route_names.dart';
import 'package:base_project_flutter_getx/features/auth/controller/login_controller.dart';
import 'package:base_project_flutter_getx/features/auth/views/login_screen.dart';
import 'package:base_project_flutter_getx/network/data_manager/data_manager.dart';
import 'package:get/get.dart';

import '../../features/auth/views/splash_screen.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */
class AppRoutes {
  static appRoutes() => [
        GetPage(
            name: RouteNames.splashScreen, page: () => const SplashScreen()),
        GetPage(
          name: RouteNames.loginScreen,
          page: () => LoginScreen(),
          binding: BindingsBuilder(() {
            Get.lazyPut(
                () => LoginController(dataManager: Get.find<DataManager>()));
          }),
        )
      ];
}
