part of 'task_bloc.dart';

@freezed
class TaskState with _$TaskState {
  const factory TaskState.initial() = InitialLoadTask;
  const factory TaskState.successLoad({
    required List<TaskLog> data,
  }) = SuccessLoadTask;
  const factory TaskState.failedLoad({
    required String message,
  }) = FailedLoadTask;
}
