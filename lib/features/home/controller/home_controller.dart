import 'dart:developer';

import 'package:base_project_flutter_getx/network/data_manager/data_manager.dart';
import 'package:base_project_flutter_getx/network/response/banner_response/banner.dart';
import 'package:base_project_flutter_getx/network/response/category_response/category.dart';
import 'package:base_project_flutter_getx/network/response/deals_response/deal.dart';

import 'package:base_project_flutter_getx/network/response/main_response.dart';
import 'package:base_project_flutter_getx/network/response/product_response/product.dart';

import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class HomeController extends GetxController {
  final DataManager _dataManager;

  HomeController(this._dataManager);

  // loading state
  var isLoading = true.obs;

  // observable for Ui
  var banners = <Banner>[].obs;
  var categories = <Category>[].obs;
  var deals = <Deal>[].obs;
  var products = <Product>[].obs;

  @override
  void onInit() {
    super.onInit();

    fetchAllData();
  }

//Fetch all data
  Future<void> fetchAllData() async {
    isLoading.value = true;
    await Future.wait([
      fetchBanners(),
      fetchCategories(),
      // fetchDeals(),
      fetchProducts(),
      // fetchProfile()
    ]);
  }

// Fetch banners
  Future<void> fetchBanners() async {
    try {
      isLoading.value = true;

      MainResponse response = await _dataManager.getBanners();
      log('Banners get');
      if (response.response.status && response.response.data != null) {
        if (response.response.data!.banners != null) {
          banners.value = response.response.data!.banners!;
          print(' Banners loaded');
        } else {
          print('No banners in response');
        }
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;

      MainResponse response = await _dataManager.getCategories();
      log('Categories get');

      if (response.response.status && response.response.data != null) {
        if (response.response.data!.categories != null) {
          categories.value = response.response.data!.categories!;
          log('categories loading');
        } else {
          log('No categories found');
        }
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      final response = await _dataManager.getProducts();
      if (response.response.status &&
          response.response.data?.products != null) {
        products.value = response.response.data!.products!;
      }
    } finally {
      isLoading.value = false;
    }
  }

// // fetch deals
//  Future<void> fetchDeals() async {
//   try {
//     isLoading.value = true;
//     final response = await _dataManager.getDeals();
//     if (response.response.status && response.response.data?.deals != null) {
//       deals.value = response.response.data!.deals!;
//     }
//   } finally {
//     isLoading.value = false;
//   }
// }

//   Future<void> fetchProducts() async {
//     try {
//       MainResponse response = await _dataManager.getProducts();
//       if (response.response.status && response.response.data != null) {
//         products.value =
//             ProductModel.fromJson(response.response.data!.toJson());
//       }
//     } catch (e) {
//       Get.snackbar('Error', e.toString());
//     }
//   }

//   Future<void> fetchProfile() async {
//     try {
//       MainResponse response = await _dataManager.getProfile();
//       if (response.response.status && response.response.data != null) {
//         profile.value = ProfileModel.fromJson(response.response.data!.toJson());
//       }
//     } catch (e) {
//       Get.snackbar('Error', e.toString());
//     }
//   }
}
