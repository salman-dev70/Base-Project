import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'deal.dart';

part 'data.freezed.dart';
part 'data.g.dart';

@freezed
class Data with _$Data {
  factory Data({
    List<Deal>? deals,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}
