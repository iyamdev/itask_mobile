import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tugasku/models/task/task_response.dart';
import 'package:tugasku/repositories/task/task_repository.dart';

part 'history_event.dart';
part 'history_state.dart';
part 'history_bloc.freezed.dart';

@injectable
class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final TaskRepository _taskRepository;
  HistoryBloc(this._taskRepository) : super(const InitialLoadTask()) {
    on<_LoadHistory>((event, emit) async {
      if (event.page == 1) {
        emit(const HistoryState.initial());
      }
      final response = await _taskRepository.histories(event.page);
      response.fold((l) {
        emit(HistoryState.failedLoad(message: l.message));
      }, (r) {
        List<TaskLog> data = [];
        if (event.page != 1) {
          data.addAll((state as SuccessLoadTask).data);
        }
        data.addAll(r.data.data);
        emit(
          HistoryState.successLoad(
            data: data,
            lastPage: r.data.lastPage,
            page: r.data.currentPage,
          ),
        );
      });
    });
  }
}
