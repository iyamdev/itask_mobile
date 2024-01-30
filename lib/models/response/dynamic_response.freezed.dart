// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dynamic_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

DynamicResponse _$DynamicResponseFromJson(Map<String, dynamic> json) {
  return _DynamicResponse.fromJson(json);
}

/// @nodoc
mixin _$DynamicResponse {
  bool get success => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  dynamic get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DynamicResponseCopyWith<DynamicResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DynamicResponseCopyWith<$Res> {
  factory $DynamicResponseCopyWith(
          DynamicResponse value, $Res Function(DynamicResponse) then) =
      _$DynamicResponseCopyWithImpl<$Res, DynamicResponse>;
  @useResult
  $Res call({bool success, String? message, dynamic result});
}

/// @nodoc
class _$DynamicResponseCopyWithImpl<$Res, $Val extends DynamicResponse>
    implements $DynamicResponseCopyWith<$Res> {
  _$DynamicResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = freezed,
    Object? result = freezed,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      result: freezed == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DynamicResponseImplCopyWith<$Res>
    implements $DynamicResponseCopyWith<$Res> {
  factory _$$DynamicResponseImplCopyWith(_$DynamicResponseImpl value,
          $Res Function(_$DynamicResponseImpl) then) =
      __$$DynamicResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool success, String? message, dynamic result});
}

/// @nodoc
class __$$DynamicResponseImplCopyWithImpl<$Res>
    extends _$DynamicResponseCopyWithImpl<$Res, _$DynamicResponseImpl>
    implements _$$DynamicResponseImplCopyWith<$Res> {
  __$$DynamicResponseImplCopyWithImpl(
      _$DynamicResponseImpl _value, $Res Function(_$DynamicResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = freezed,
    Object? result = freezed,
  }) {
    return _then(_$DynamicResponseImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      result: freezed == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DynamicResponseImpl implements _DynamicResponse {
  const _$DynamicResponseImpl(
      {required this.success, required this.message, this.result});

  factory _$DynamicResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DynamicResponseImplFromJson(json);

  @override
  final bool success;
  @override
  final String? message;
  @override
  final dynamic result;

  @override
  String toString() {
    return 'DynamicResponse(success: $success, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DynamicResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.result, result));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, message,
      const DeepCollectionEquality().hash(result));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DynamicResponseImplCopyWith<_$DynamicResponseImpl> get copyWith =>
      __$$DynamicResponseImplCopyWithImpl<_$DynamicResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DynamicResponseImplToJson(
      this,
    );
  }
}

abstract class _DynamicResponse implements DynamicResponse {
  const factory _DynamicResponse(
      {required final bool success,
      required final String? message,
      final dynamic result}) = _$DynamicResponseImpl;

  factory _DynamicResponse.fromJson(Map<String, dynamic> json) =
      _$DynamicResponseImpl.fromJson;

  @override
  bool get success;
  @override
  String? get message;
  @override
  dynamic get result;
  @override
  @JsonKey(ignore: true)
  _$$DynamicResponseImplCopyWith<_$DynamicResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
