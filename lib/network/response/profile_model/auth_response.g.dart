// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthResponseImpl _$$AuthResponseImplFromJson(Map<String, dynamic> json) =>
    _$AuthResponseImpl(
      iCode: json['iCode'] as String?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      gender: json['gender'] as String?,
      city: json['city'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      avatar: json['avatar'] as String?,
      about: json['about'] as String?,
    );

Map<String, dynamic> _$$AuthResponseImplToJson(_$AuthResponseImpl instance) =>
    <String, dynamic>{
      'iCode': instance.iCode,
      'fullName': instance.fullName,
      'email': instance.email,
      'gender': instance.gender,
      'city': instance.city,
      'phoneNumber': instance.phoneNumber,
      'avatar': instance.avatar,
      'about': instance.about,
    };
