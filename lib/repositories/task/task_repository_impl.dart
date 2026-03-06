import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:tugasku/models/response/dynamic_response.dart';
import 'package:tugasku/models/response/error_response.dart';
import 'package:tugasku/models/task/task_response.dart';
import 'package:tugasku/services/api_service.dart';

import 'task_repository.dart';

@LazySingleton(as: TaskRepository)
class TaskRepositoryImpl implements TaskRepository {
  final ApiService _apiService;

  TaskRepositoryImpl(this._apiService);

  @override
  Future<Either<ErrorResponse, TaskResponse>> tasks() async {
    try {
      Response response = await _apiService.dio.get('/v1/tasks');
      if (response.statusCode == HttpStatus.ok) {
        final r = TaskResponse.fromJson(response.data);
        return right(r);
      } else {
        return left(ErrorResponse(
          success: false,
          message: response.data['message'],
        ));
      }
    } on DioException catch (e) {
      try {
        return left(ErrorResponse(
          success: false,
          message: e.response?.data['message'],
        ));
      } catch (e) {
        return left(const ErrorResponse(
          success: false,
          message: 'Gagal Mengambil Data',
        ));
      }
    } catch (e) {
      return left(ErrorResponse(
        success: false,
        message: e.toString(),
      ));
    }
  }

  @override
  Future<Either<ErrorResponse, HistoryResponse>> histories(int page) async {
    try {
      Response response =
          await _apiService.dio.get('/v1/histories', queryParameters: {
        'page': page,
      });
      if (response.statusCode == HttpStatus.ok) {
        final r = HistoryResponse.fromJson(response.data);
        return right(r);
      } else {
        return left(ErrorResponse(
          success: false,
          message: response.data['message'],
        ));
      }
    } on DioException catch (e) {
      try {
        return left(ErrorResponse(
          success: false,
          message: e.response?.data['message'],
        ));
      } catch (e) {
        return left(const ErrorResponse(
          success: false,
          message: 'Gagal Mengambil Data',
        ));
      }
    } catch (e) {
      return left(ErrorResponse(
        success: false,
        message: e.toString(),
      ));
    }
  }

  @override
  Future<Either<ErrorResponse, DynamicResponse>> updateTask({
    required int taskId,
    required String status,
    required String note,
    required File image,
  }) async {
    try {
      Response response = await _apiService.dio.post(
        '/v1/tasks/$taskId',
        data: FormData.fromMap({
          'status': status,
          'note': note,
          'image': await MultipartFile.fromFile(image.path),
        }),
      );
      if (response.statusCode == HttpStatus.ok) {
        final r = DynamicResponse.fromJson(response.data);
        return right(r);
      } else {
        return left(ErrorResponse(
          success: false,
          message: response.data['message'],
        ));
      }
    } on DioException catch (e) {
      try {
        return left(ErrorResponse(
          success: false,
          message: e.response?.data['message'],
        ));
      } catch (e) {
        return left(const ErrorResponse(
          success: false,
          message: 'Gagal Update Tugas',
        ));
      }
    } catch (e) {
      return left(ErrorResponse(
        success: false,
        message: e.toString(),
      ));
    }
  }
}
