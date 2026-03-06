import 'dart:io';

import 'package:tugasku/models/response/dynamic_response.dart';
import 'package:tugasku/models/response/error_response.dart';
import 'package:dartz/dartz.dart';
import 'package:tugasku/models/task/task_response.dart';

abstract class TaskRepository {
  Future<Either<ErrorResponse, HistoryResponse>> histories(int page);
  Future<Either<ErrorResponse, TaskResponse>> tasks();
  Future<Either<ErrorResponse, DynamicResponse>> updateTask({
    required int taskId,
    required String status,
    required String note,
    required File image,
  });
}
