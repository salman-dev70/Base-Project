import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_response.freezed.dart';
part 'auth_response.g.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

@freezed
class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    String? iCode,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? gender,
    String? city,
    String? state,
    String? country,
    int? postalCode,
    String? address,
    int? age,
    String? passportNumber,
    String? licenseNumber,
    String? about,
    String? avatar,
    String? firebaseCustomToken,
    String? jwt,
    int? otp,
    String? userId,
    String? status,
    String? currentStep,
    bool? isPhoneNumberVerified,
    bool? isEmailVerified,
    bool? isAccountVerified,
    bool? isProfilePhotoVerified,
    bool? isLicenseVerified,
    bool? isPassportVerified,
    bool? isLicenseSelected,
    bool? isPassportSelected,
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, Object?> json) =>
      _$AuthResponseFromJson(json);
}
