// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskResponseImpl _$$TaskResponseImplFromJson(Map<String, dynamic> json) =>
    _$TaskResponseImpl(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => TaskLog.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TaskResponseImplToJson(_$TaskResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

_$HistoryResponseImpl _$$HistoryResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoryResponseImpl(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: HistoryData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$HistoryResponseImplToJson(
        _$HistoryResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

_$HistoryDataImpl _$$HistoryDataImplFromJson(Map<String, dynamic> json) =>
    _$HistoryDataImpl(
      currentPage: json['current_page'] as int,
      lastPage: json['last_page'] as int,
      data: (json['data'] as List<dynamic>)
          .map((e) => TaskLog.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$HistoryDataImplToJson(_$HistoryDataImpl instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'data': instance.data,
    };

_$TaskLogImpl _$$TaskLogImplFromJson(Map<String, dynamic> json) =>
    _$TaskLogImpl(
      id: json['id'] as int,
      date: DateTime.parse(json['date'] as String),
      doDate: json['do_date'] == null
          ? null
          : DateTime.parse(json['do_date'] as String),
      note: json['note'] as String?,
      photoUrl: json['photo_url'] as String?,
      status: json['status'] as String,
      taskId: json['task_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      task: Task.fromJson(json['task'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TaskLogImplToJson(_$TaskLogImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date.toIso8601String(),
      'do_date': instance.doDate?.toIso8601String(),
      'note': instance.note,
      'photo_url': instance.photoUrl,
      'status': instance.status,
      'task_id': instance.taskId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'task': instance.task,
    };

_$TaskImpl _$$TaskImplFromJson(Map<String, dynamic> json) => _$TaskImpl(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      isRepeat: json['is_repeat'] as String,
      repeatDays: (json['repeat_days'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      status: json['status'] as String,
      supervisorId: json['supervisor_id'] as String,
      workerId: json['worker_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$TaskImplToJson(_$TaskImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'is_repeat': instance.isRepeat,
      'repeat_days': instance.repeatDays,
      'status': instance.status,
      'supervisor_id': instance.supervisorId,
      'worker_id': instance.workerId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
