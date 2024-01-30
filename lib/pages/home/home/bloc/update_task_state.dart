part of 'update_task_bloc.dart';

@freezed
class UpdateTaskState with _$UpdateTaskState {
  const factory UpdateTaskState.initial() = InitialUpdateTask;
  const factory UpdateTaskState.success() = SuccessUpdateTask;
  const factory UpdateTaskState.failed(String message) = FailedUpdateTask;
}
