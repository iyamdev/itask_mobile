// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dynamic_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DynamicResponseImpl _$$DynamicResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$DynamicResponseImpl(
      success: json['success'] as bool,
      message: json['message'] as String?,
      result: json['result'],
    );

Map<String, dynamic> _$$DynamicResponseImplToJson(
        _$DynamicResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'result': instance.result,
    };
