// To parse this JSON data, do
//
//     final taskResponse = taskResponseFromJson(jsonString);

// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'task_response.freezed.dart';
part 'task_response.g.dart';

TaskResponse taskResponseFromJson(String str) => TaskResponse.fromJson(json.decode(str));

String taskResponseToJson(TaskResponse data) => json.encode(data.toJson());

@freezed
class TaskResponse with _$TaskResponse {
    const factory TaskResponse({
        @JsonKey(name: "success")
        required bool success,
        @JsonKey(name: "message")
        required String message,
        @JsonKey(name: "data")
        required List<TaskLog> data,
    }) = _TaskResponse;

    factory TaskResponse.fromJson(Map<String, dynamic> json) => _$TaskResponseFromJson(json);
}

@freezed
class TaskLog with _$TaskLog {
    const factory TaskLog({
        @JsonKey(name: "id")
        required int id,
        @JsonKey(name: "date")
        required DateTime date,
        @JsonKey(name: "do_date")
        required DateTime? doDate,
        @JsonKey(name: "note")
        required String? note,
        @JsonKey(name: "photo_url")
        required String? photoUrl,
        @JsonKey(name: "status")
        required String status,
        @JsonKey(name: "task_id")
        required String taskId,
        @JsonKey(name: "created_at")
        required DateTime createdAt,
        @JsonKey(name: "updated_at")
        required DateTime updatedAt,
        @JsonKey(name: "task")
        required Task task,
    }) = _TaskLog;

    factory TaskLog.fromJson(Map<String, dynamic> json) => _$TaskLogFromJson(json);
}

@freezed
class Task with _$Task {
    const factory Task({
        @JsonKey(name: "id")
        required int id,
        @JsonKey(name: "name")
        required String name,
        @JsonKey(name: "description")
        required String? description,
        @JsonKey(name: "start_date")
        required DateTime startDate,
        @JsonKey(name: "end_date")
        required DateTime endDate,
        @JsonKey(name: "is_repeat")
        required String isRepeat,
        @JsonKey(name: "repeat_days")
        required List<String> repeatDays,
        @JsonKey(name: "status")
        required String status,
        @JsonKey(name: "supervisor_id")
        required String supervisorId,
        @JsonKey(name: "worker_id")
        required String workerId,
        @JsonKey(name: "created_at")
        required DateTime createdAt,
        @JsonKey(name: "updated_at")
        required DateTime updatedAt,
    }) = _Task;

    factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
}
