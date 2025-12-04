import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'auth_response.dart';

part 'data.freezed.dart';
part 'data.g.dart';

@freezed
class Data with _$Data {
  factory Data({
    AuthResponse? authResponse,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}
