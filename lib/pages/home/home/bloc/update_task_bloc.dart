import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tugasku/repositories/task/task_repository.dart';

part 'update_task_event.dart';
part 'update_task_state.dart';
part 'update_task_bloc.freezed.dart';

@injectable
class UpdateTaskBloc extends Bloc<UpdateTaskEvent, UpdateTaskState> {
  final TaskRepository _taskRepository;
  UpdateTaskBloc(this._taskRepository) : super(const InitialUpdateTask()) {
    on<_UpdateTask>((event, emit) async {
      emit(const InitialUpdateTask());
      final response = await _taskRepository.updateTask(
        taskId: event.taskId,
        status: 'done',
        note: event.note,
        image: event.image,
      );
      response.fold((l) {
        emit(UpdateTaskState.failed(l.message));
      }, (r) {
        emit(const UpdateTaskState.success());
      });
    });
  }
}
