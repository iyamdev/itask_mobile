// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dynamic_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DynamicResponseImpl _$$DynamicResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$DynamicResponseImpl(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      result: json['result'],
    );

Map<String, dynamic> _$$DynamicResponseImplToJson(
        _$DynamicResponseImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };
