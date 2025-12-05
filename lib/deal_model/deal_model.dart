import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'response.dart';

part 'deal_model.freezed.dart';
part 'deal_model.g.dart';

@freezed
class DealModel with _$DealModel {
  factory DealModel({
    Response? response,
  }) = _DealModel;

  factory DealModel.fromJson(Map<String, dynamic> json) =>
      _$DealModelFromJson(json);
}
