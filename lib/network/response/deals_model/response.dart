import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'data.dart';

part 'response.freezed.dart';
part 'response.g.dart';

@freezed
class Response with _$Response {
  factory Response({
    bool? status,
    Data? data,
  }) = _Response;

  factory Response.fromJson(Map<String, dynamic> json) =>
      _$ResponseFromJson(json);
}
