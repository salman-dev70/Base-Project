import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_request_body.freezed.dart';
part 'auth_request_body.g.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

@freezed
class AuthRequestBody with _$AuthRequestBody {
  const factory AuthRequestBody({
    String? accountIdentifier,
    String? iCode,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? gender,
    String? city,
    String? state,
    String? country,
    String? postalCode,
    String? address,
    String? age,
    String? passportNumber,
    String? licenseNumber,
    String? about,
    String? avatar,
    String? password,
    int? otp,
    String? otpMethod,
    String? otpIdentifier,
    int? questionId,
    String? securityQuestion,
    String? securityAnswer,
    String? deviceId,
    String? deviceType,
    String? deviceToken,
    String? platform,
  }) = _AuthRequestBody;

  factory AuthRequestBody.fromJson(Map<String, Object?> json) =>
      _$AuthRequestBodyFromJson(json);
}
