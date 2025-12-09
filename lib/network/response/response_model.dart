import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

import 'data_model.dart';

part 'response_model.freezed.dart';
part 'response_model.g.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */
@freezed
class ResponseModel with _$ResponseModel {
  const factory ResponseModel({
    required bool status,
    dynamic message,
    DataModel? data,
    int? errorCode,
  }) = _ResponseModel;

  factory ResponseModel.fromJson(Map<String, Object?> json) =>
      _$ResponseModelFromJson(json);
}
