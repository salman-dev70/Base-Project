import 'package:base_project_flutter_getx/network/data_manager/data_manager.dart';
import 'package:base_project_flutter_getx/network/service/Mock_service.dart';
import 'package:base_project_flutter_getx/network/service/local_api_client.dart';
import 'package:get/get.dart';

import '../controller/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController(Get.find<DataManager>()));
  }
}
