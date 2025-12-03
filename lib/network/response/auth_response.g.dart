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
      phoneNumber: json['phoneNumber'] as String?,
      gender: json['gender'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      postalCode: (json['postalCode'] as num?)?.toInt(),
      address: json['address'] as String?,
      age: (json['age'] as num?)?.toInt(),
      passportNumber: json['passportNumber'] as String?,
      licenseNumber: json['licenseNumber'] as String?,
      about: json['about'] as String?,
      avatar: json['avatar'] as String?,
      firebaseCustomToken: json['firebaseCustomToken'] as String?,
      jwt: json['jwt'] as String?,
      otp: (json['otp'] as num?)?.toInt(),
      userId: json['userId'] as String?,
      status: json['status'] as String?,
      currentStep: json['currentStep'] as String?,
      isPhoneNumberVerified: json['isPhoneNumberVerified'] as bool?,
      isEmailVerified: json['isEmailVerified'] as bool?,
      isAccountVerified: json['isAccountVerified'] as bool?,
      isProfilePhotoVerified: json['isProfilePhotoVerified'] as bool?,
      isLicenseVerified: json['isLicenseVerified'] as bool?,
      isPassportVerified: json['isPassportVerified'] as bool?,
      isLicenseSelected: json['isLicenseSelected'] as bool?,
      isPassportSelected: json['isPassportSelected'] as bool?,
    );

Map<String, dynamic> _$$AuthResponseImplToJson(_$AuthResponseImpl instance) =>
    <String, dynamic>{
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
      'firebaseCustomToken': instance.firebaseCustomToken,
      'jwt': instance.jwt,
      'otp': instance.otp,
      'userId': instance.userId,
      'status': instance.status,
      'currentStep': instance.currentStep,
      'isPhoneNumberVerified': instance.isPhoneNumberVerified,
      'isEmailVerified': instance.isEmailVerified,
      'isAccountVerified': instance.isAccountVerified,
      'isProfilePhotoVerified': instance.isProfilePhotoVerified,
      'isLicenseVerified': instance.isLicenseVerified,
      'isPassportVerified': instance.isPassportVerified,
      'isLicenseSelected': instance.isLicenseSelected,
      'isPassportSelected': instance.isPassportSelected,
    };
