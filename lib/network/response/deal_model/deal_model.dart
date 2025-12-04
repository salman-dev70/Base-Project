import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'deal.dart';

part 'deal_model.freezed.dart';
part 'deal_model.g.dart';

@freezed
class DealModel with _$DealModel {
  factory DealModel({
    List<Deal>? deals,
  }) = _DealModel;

  factory DealModel.fromJson(Map<String, dynamic> json) =>
      _$DealModelFromJson(json);
}
