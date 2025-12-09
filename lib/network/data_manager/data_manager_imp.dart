import '../request/auth_request_body.dart';
import '../response/main_response.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */
abstract class DataManagerImp {
  Future<MainResponse> signIn(AuthRequestBody signInBody);
  Future<MainResponse> getBanners();
  Future<MainResponse> getCategories();
  // Future<MainResponse> getDeals();
  // Future<MainResponse> getProducts();
  // Future<MainResponse> getProfile();
}
