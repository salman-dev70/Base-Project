import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'response.dart';

part 'deals_model.freezed.dart';
part 'deals_model.g.dart';

@freezed
class DealsModel with _$DealsModel {
  factory DealsModel({
    Response? response,
  }) = _DealsModel;

  factory DealsModel.fromJson(Map<String, dynamic> json) =>
      _$DealsModelFromJson(json);
}
