import 'package:base_project_flutter_getx/network/service/Mock_service.dart';
import 'package:get/get.dart';

import '../controller/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MockService());
    Get.lazyPut(() => HomeController(Get.find<MockService>()));
  }
}
