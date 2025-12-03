// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthRequestBodyImpl _$$AuthRequestBodyImplFromJson(
        Map<String, dynamic> json) =>
    _$AuthRequestBodyImpl(
      accountIdentifier: json['accountIdentifier'] as String?,
      iCode: json['iCode'] as String?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      gender: json['gender'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      postalCode: json['postalCode'] as String?,
      address: json['address'] as String?,
      age: json['age'] as String?,
      passportNumber: json['passportNumber'] as String?,
      licenseNumber: json['licenseNumber'] as String?,
      about: json['about'] as String?,
      avatar: json['avatar'] as String?,
      password: json['password'] as String?,
      otp: (json['otp'] as num?)?.toInt(),
      otpMethod: json['otpMethod'] as String?,
      otpIdentifier: json['otpIdentifier'] as String?,
      questionId: (json['questionId'] as num?)?.toInt(),
      securityQuestion: json['securityQuestion'] as String?,
      securityAnswer: json['securityAnswer'] as String?,
      deviceId: json['deviceId'] as String?,
      deviceType: json['deviceType'] as String?,
      deviceToken: json['deviceToken'] as String?,
      platform: json['platform'] as String?,
    );

Map<String, dynamic> _$$AuthRequestBodyImplToJson(
        _$AuthRequestBodyImpl instance) =>
    <String, dynamic>{
      'accountIdentifier': instance.accountIdentifier,
      'iCode': instance.iCode,
      'fullName': instance.fullName,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'gender': instance.gender,
      'city': instance.city,
      'state': instance.state,
      'country': instance.country,
      'postalCode': instance.postalCode,
      'address': instance.address,
      'age': instance.age,
      'passportNumber': instance.passportNumber,
      'licenseNumber': instance.licenseNumber,
      'about': instance.about,
      'avatar': instance.avatar,
      'password': instance.password,
      'otp': instance.otp,
      'otpMethod': instance.otpMethod,
      'otpIdentifier': instance.otpIdentifier,
      'questionId': instance.questionId,
      'securityQuestion': instance.securityQuestion,
      'securityAnswer': instance.securityAnswer,
      'deviceId': instance.deviceId,
      'deviceType': instance.deviceType,
      'deviceToken': instance.deviceToken,
      'platform': instance.platform,
    };
