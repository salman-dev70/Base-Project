import 'package:base_project_flutter_getx/network/response/banner_response/banner.dart';
import 'package:base_project_flutter_getx/network/response/category_response/category.dart';
import 'package:base_project_flutter_getx/network/response/deals_response/deal.dart';
import 'package:base_project_flutter_getx/network/response/product_response/product.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

import 'auth_response.dart';

part 'data_model.freezed.dart';
part 'data_model.g.dart';

@freezed
class DataModel with _$DataModel {
  const factory DataModel({
    AuthResponse? authResponse,
    List<Banner>? banners,
    List<Category>? categories,
    List<Product>? products,
  }) = _DataModel;

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);
}
