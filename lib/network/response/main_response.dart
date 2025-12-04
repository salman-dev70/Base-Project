import 'package:base_project_flutter_getx/network/response/response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'main_response.freezed.dart';
part 'main_response.g.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

@freezed
class MainResponse with _$MainResponse {
  const factory MainResponse({
    required ResponseModel response,
  }) = _MainResponse;

  factory MainResponse.fromJson(Map<String, Object?> json) =>
      _$MainResponseFromJson(json);
}
