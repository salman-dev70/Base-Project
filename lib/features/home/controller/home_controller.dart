import 'package:base_project_flutter_getx/network/data_manager/data_manager.dart';
import 'package:base_project_flutter_getx/network/response/banner_model/banner_model.dart';
import 'package:base_project_flutter_getx/network/response/categories_model/categories_model.dart';
import 'package:base_project_flutter_getx/network/response/data_model.dart';
import 'package:base_project_flutter_getx/network/response/deals_model/deals_model.dart';

import 'package:base_project_flutter_getx/network/response/main_response.dart';
import 'package:base_project_flutter_getx/network/response/product_model/product.dart';
import 'package:base_project_flutter_getx/network/response/product_model/product_model.dart';
import 'package:base_project_flutter_getx/network/response/profile_model/profile_model.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class HomeController extends GetxController {
  final DataManager _dataManager;

  HomeController(this._dataManager);

  // loading state
  var isLoading = true.obs;

  // observable for Ui
  var banners = BannerModel().obs;
  var categories = CategoriesModel().obs;
  var deals = DealsModel().obs;
  var products = ProductModel().obs;
  var profile = ProfileModel().obs;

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
      fetchDeals(),
      fetchProducts(),
      fetchProfile()
    ]);
  }

// Fetch banners
  Future<void> fetchBanners() async {
    try {
      MainResponse response = await _dataManager.getBanners();
      if (response.response.status && response.response.data != null) {
        // DataModel ke andar banners ko extract karo
        final data = response.response.data!;
        if (data.banners != null) {
          banners.value = data.banners!;
        }
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

// fetch categories
  Future<void> fetchCategories() async {
    try {
      MainResponse response = await _dataManager.getCategories();
      if (response.response.status && response.response.data != null) {
        CategoriesModel.fromJson(response.response.data!.toJson());
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

// fetch deals
  Future<void> fetchDeals() async {
    try {
      MainResponse response = await _dataManager.getDeals();
      if (response.response.status && response.response.data != null) {
        DealsModel.fromJson(response.response.data!.toJson());
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> fetchProducts() async {
    try {
      MainResponse response = await _dataManager.getProducts();
      if (response.response.status && response.response.data != null) {
        products.value =
            ProductModel.fromJson(response.response.data!.toJson());
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> fetchProfile() async {
    try {
      MainResponse response = await _dataManager.getProfile();
      if (response.response.status && response.response.data != null) {
        profile.value = ProfileModel.fromJson(response.response.data!.toJson());
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
