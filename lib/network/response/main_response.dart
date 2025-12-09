import 'package:freezed_annotation/freezed_annotation.dart';
import 'response_model.dart';

part 'main_response.freezed.dart';
part 'main_response.g.dart';

@freezed
class MainResponse with _$MainResponse {
  const factory MainResponse({
    required ResponseModel response,
  }) = _MainResponse;

  factory MainResponse.fromJson(Map<String, Object?> json) =>
      _$MainResponseFromJson(json);
}
