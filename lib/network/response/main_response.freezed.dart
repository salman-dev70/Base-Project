// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'main_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MainResponse _$MainResponseFromJson(Map<String, dynamic> json) {
  return _MainResponse.fromJson(json);
}

/// @nodoc
mixin _$MainResponse {
  ResponseModel get response => throw _privateConstructorUsedError;

  /// Serializes this MainResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MainResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MainResponseCopyWith<MainResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MainResponseCopyWith<$Res> {
  factory $MainResponseCopyWith(
          MainResponse value, $Res Function(MainResponse) then) =
      _$MainResponseCopyWithImpl<$Res, MainResponse>;
  @useResult
  $Res call({ResponseModel response});

  $ResponseModelCopyWith<$Res> get response;
}

/// @nodoc
class _$MainResponseCopyWithImpl<$Res, $Val extends MainResponse>
    implements $MainResponseCopyWith<$Res> {
  _$MainResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MainResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? response = null,
  }) {
    return _then(_value.copyWith(
      response: null == response
          ? _value.response
          : response // ignore: cast_nullable_to_non_nullable
              as ResponseModel,
    ) as $Val);
  }

  /// Create a copy of MainResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ResponseModelCopyWith<$Res> get response {
    return $ResponseModelCopyWith<$Res>(_value.response, (value) {
      return _then(_value.copyWith(response: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MainResponseImplCopyWith<$Res>
    implements $MainResponseCopyWith<$Res> {
  factory _$$MainResponseImplCopyWith(
          _$MainResponseImpl value, $Res Function(_$MainResponseImpl) then) =
      __$$MainResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ResponseModel response});

  @override
  $ResponseModelCopyWith<$Res> get response;
}

/// @nodoc
class __$$MainResponseImplCopyWithImpl<$Res>
    extends _$MainResponseCopyWithImpl<$Res, _$MainResponseImpl>
    implements _$$MainResponseImplCopyWith<$Res> {
  __$$MainResponseImplCopyWithImpl(
      _$MainResponseImpl _value, $Res Function(_$MainResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of MainResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? response = null,
  }) {
    return _then(_$MainResponseImpl(
      response: null == response
          ? _value.response
          : response // ignore: cast_nullable_to_non_nullable
              as ResponseModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MainResponseImpl implements _MainResponse {
  const _$MainResponseImpl({required this.response});

  factory _$MainResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MainResponseImplFromJson(json);

  @override
  final ResponseModel response;

  @override
  String toString() {
    return 'MainResponse(response: $response)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MainResponseImpl &&
            (identical(other.response, response) ||
                other.response == response));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, response);

  /// Create a copy of MainResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MainResponseImplCopyWith<_$MainResponseImpl> get copyWith =>
      __$$MainResponseImplCopyWithImpl<_$MainResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MainResponseImplToJson(
      this,
    );
  }
}

abstract class _MainResponse implements MainResponse {
  const factory _MainResponse({required final ResponseModel response}) =
      _$MainResponseImpl;

  factory _MainResponse.fromJson(Map<String, dynamic> json) =
      _$MainResponseImpl.fromJson;

  @override
  ResponseModel get response;

  /// Create a copy of MainResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MainResponseImplCopyWith<_$MainResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
