// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deals_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DealsModelImpl _$$DealsModelImplFromJson(Map<String, dynamic> json) =>
    _$DealsModelImpl(
      response: json['response'] == null
          ? null
          : Response.fromJson(json['response'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DealsModelImplToJson(_$DealsModelImpl instance) =>
    <String, dynamic>{
      'response': instance.response,
    };
