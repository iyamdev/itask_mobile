part of 'update_task_bloc.dart';

@freezed
class UpdateTaskEvent with _$UpdateTaskEvent {
  const factory UpdateTaskEvent.updateTask({
    required int taskId,
    required String note,
    required File image,
  }) = _UpdateTask;
}