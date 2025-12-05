import 'package:base_project_flutter_getx/network/response/banner_model/banner_model.dart';
import 'package:base_project_flutter_getx/network/response/categories_model/categories_model.dart';

import 'package:base_project_flutter_getx/network/response/deals_model/deals_model.dart';
import 'package:base_project_flutter_getx/network/response/product_model/product_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

import 'auth_response.dart';

part 'data_model.freezed.dart';
part 'data_model.g.dart';

@freezed
class DataModel with _$DataModel {
  const factory DataModel({
    AuthResponse? authResponse,
    BannerModel? banners,
    CategoriesModel? categories,
    DealsModel? deals,
    ProductModel? products,
  }) = _DataModel;

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);
}
