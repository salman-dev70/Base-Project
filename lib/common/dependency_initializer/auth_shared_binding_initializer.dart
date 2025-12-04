import '../../../network/data_manager/data_manager.dart';
import '../../../network/service/local_api_client.dart';
import 'package:get/get.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */
class DependencyInitializer {
  static void init() {
    if (!Get.isRegistered<LocalApiClient>()) {
      Get.lazyPut<LocalApiClient>(() => LocalApiClient(), fenix: false);
    }

    if (!Get.isRegistered<DataManager>()) {
      Get.lazyPut<DataManager>(
          () => DataManager(localApiClient: Get.find<LocalApiClient>()),
          fenix: false);
    }
  }
}
