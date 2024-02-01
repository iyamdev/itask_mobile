part of 'history_bloc.dart';

@freezed
class HistoryState with _$HistoryState {
  const factory HistoryState.initial() = InitialLoadTask;
  const factory HistoryState.successLoad({
    required int page,
    required int lastPage,
    required List<TaskLog> data,
  }) = SuccessLoadTask;
  const factory HistoryState.failedLoad({
    required String message,
  }) = FailedLoadTask;
}
