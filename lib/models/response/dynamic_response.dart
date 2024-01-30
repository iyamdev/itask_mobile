import 'package:freezed_annotation/freezed_annotation.dart';

part 'dynamic_response.freezed.dart';
part 'dynamic_response.g.dart';

@freezed
class DynamicResponse with _$DynamicResponse {
  const factory DynamicResponse({
    required bool success,
    required String? message,
    dynamic result,
  }) = _DynamicResponse;

  factory DynamicResponse.fromJson(Map<String, Object?> json) =>
      _$DynamicResponseFromJson(json);
}
