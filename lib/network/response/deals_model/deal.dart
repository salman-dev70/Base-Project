import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'deal.freezed.dart';
part 'deal.g.dart';

@freezed
class Deal with _$Deal {
  factory Deal({
    int? id,
    String? name,
    String? image,
    int? oldPrice,
    int? newPrice,
  }) = _Deal;

  factory Deal.fromJson(Map<String, dynamic> json) => _$DealFromJson(json);
}
