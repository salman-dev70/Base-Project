// import 'dart:convert';

// import 'package:base_project_flutter_getx/network/response/banner_model/banner_model.dart';
// import 'package:base_project_flutter_getx/network/response/categories_model/categories_model.dart';
// import 'package:base_project_flutter_getx/network/response/deal_model/deal_model.dart';
// import 'package:base_project_flutter_getx/network/response/product_model/product_model.dart';
// import 'package:base_project_flutter_getx/network/response/profile_model/profile_model.dart';
// import 'package:flutter/services.dart';

// class MockService {
//   //

//   Future<BannerModel> fetchBanners() async {
//     try {
//       final String response =
//           await rootBundle.loadString('assets/json/banners.json');

//       final jsonData = jsonDecode(response);

//       return BannerModel.fromJson(jsonData);
//     } catch (e) {
//       throw Exception("Error loading banners: $e");
//     }
//   }

//   /// Category service
//   Future<CategoriesModel> fetchCategories() async {
//     try {
//       final String response =
//           await rootBundle.loadString('assets/json/category.json');

//       final jsonData = jsonDecode(response);

//       return CategoriesModel.fromJson(jsonData);
//     } catch (e) {
//       throw Exception("Error loading categories: $e");
//     }
//   }

//   // deal service
//   Future<DealModel> fetchDeals() async {
//     try {
//       final String response =
//           await rootBundle.loadString('assets/json/deals.json');

//       final jsonData = jsonDecode(response);

//       return DealModel.fromJson(jsonData);
//     } catch (e) {
//       throw Exception("Error loading deals: $e");
//     }
//   }

//   // Product service
//   Future<ProductModel> fetchProducts() async {
//     try {
//       final response = await rootBundle.loadString('assets/json/products.json');

//       final jsonData = jsonDecode(response);

//       return ProductModel.fromJson(jsonData);
//     } catch (e) {
//       throw Exception("Error loading products: $e");
//     }
//   }

//   // profile service
//   Future<ProfileModel> fetchProfile() async {
//     try {
//       final response = await rootBundle.loadString('assets/json/profile.json');
//       final jsonData = jsonDecode(response);

//       return ProfileModel.fromJson(jsonData);
//     } catch (e) {
//       throw Exception("Error loading profile: $e");
//     }
//   }
// }
