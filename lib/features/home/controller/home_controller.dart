import 'package:base_project_flutter_getx/network/service/Mock_service.dart';
import 'package:get/get.dart';
import 'package:base_project_flutter_getx/network/response/banner_model/banner_model.dart';
import 'package:base_project_flutter_getx/network/response/categories_model/categories_model.dart';
import 'package:base_project_flutter_getx/network/response/deal_model/deal_model.dart';
import 'package:base_project_flutter_getx/network/response/product_model/product_model.dart';
import 'package:base_project_flutter_getx/network/response/profile_model/profile_model.dart';

class HomeController extends GetxController {
  final MockService mockService;

  HomeController(this.mockService);

  /// Observables
  Rx<BannerModel?> banners = Rx<BannerModel?>(null);
  Rx<CategoriesModel?> categories = Rx<CategoriesModel?>(null);
  Rx<DealModel?> deals = Rx<DealModel?>(null);
  Rx<ProductModel?> products = Rx<ProductModel?>(null);
  Rx<ProfileModel?> profile = Rx<ProfileModel?>(null);

  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllData();
  }

  Future<void> fetchAllData() async {
    try {
      isLoading.value = true;

      banners.value = await mockService.fetchBanners();
      categories.value = await mockService.fetchCategories();
      deals.value = await mockService.fetchDeals();
      products.value = await mockService.fetchProducts();
      profile.value = await mockService.fetchProfile();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
