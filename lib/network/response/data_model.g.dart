// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DataModelImpl _$$DataModelImplFromJson(Map<String, dynamic> json) =>
    _$DataModelImpl(
      authResponse: json['authResponse'] == null
          ? null
          : AuthResponse.fromJson(json['authResponse'] as Map<String, dynamic>),
      banners: json['banners'] == null
          ? null
          : BannerModel.fromJson(json['banners'] as Map<String, dynamic>),
      categories: json['categories'] == null
          ? null
          : CategoriesModel.fromJson(
              json['categories'] as Map<String, dynamic>),
      deals: json['deals'] == null
          ? null
          : DealsModel.fromJson(json['deals'] as Map<String, dynamic>),
      products: json['products'] == null
          ? null
          : ProductModel.fromJson(json['products'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DataModelImplToJson(_$DataModelImpl instance) =>
    <String, dynamic>{
      'authResponse': instance.authResponse,
      'banners': instance.banners,
      'categories': instance.categories,
      'deals': instance.deals,
      'products': instance.products,
    };
