import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tugasku/models/task/task_response.dart';
import 'package:tugasku/repositories/task/task_repository.dart';

part 'task_event.dart';
part 'task_state.dart';
part 'task_bloc.freezed.dart';

@injectable
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository _taskRepository;
  TaskBloc(this._taskRepository) : super(const InitialLoadTask()) {
    on<_LoadTask>((event, emit) async {
      emit(const TaskState.initial());
      final response = await _taskRepository.tasks();
      response.fold((l) {
        emit(TaskState.failedLoad(message: l.message));
      }, (r) {
        emit(TaskState.successLoad(data: r.data));
      });
    });
  }
}
