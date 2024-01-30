import 'package:freezed_annotation/freezed_annotation.dart';

part 'dynamic_response.freezed.dart';
part 'dynamic_response.g.dart';

@freezed
class DynamicResponse with _$DynamicResponse {
  const factory DynamicResponse({
    @Default(0) int status,
    @Default('') String message,
    dynamic result,
  }) = _DynamicResponse;

  factory DynamicResponse.fromJson(Map<String, Object?> json) =>
      _$DynamicResponseFromJson(json);
}
