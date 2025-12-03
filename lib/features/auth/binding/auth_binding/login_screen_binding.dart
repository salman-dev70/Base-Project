import 'package:get/get.dart';

import '../../../../network/data_manager/data_manager.dart';
import '../../controller/login_controller.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class LoginScreenBinding extends Bindings {
  @override
  void dependencies() {
    // Register LoginController and inject DataManager
    Get.lazyPut<LoginController>(
      () => LoginController(dataManager: Get.find<DataManager>()),
      fenix: false,
    );
  }
}
