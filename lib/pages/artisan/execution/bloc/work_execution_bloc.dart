import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'work_execution_event.dart';
import 'work_execution_state.dart';

class WorkExecutionBloc extends Bloc<WorkExecutionEvent, WorkExecutionState> {
  WorkExecutionBloc() : super(const WorkExecutionState()) {
    on<WorkStarted>(_onStarted);
    on<WorkProgressUpdated>(_onProgressUpdated);
  }

  Future<void> _onStarted(
    WorkStarted event,
    Emitter<WorkExecutionState> emit,
  ) async {
    emit(state.copyWith(status: WorkExecutionStatus.starting));
    try {
      await ArtisanAPI.startWork(event.jobId);
      emit(state.copyWith(status: WorkExecutionStatus.inProgress));
    } catch (e) {
      emit(
        state.copyWith(
          status: WorkExecutionStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onProgressUpdated(
    WorkProgressUpdated event,
    Emitter<WorkExecutionState> emit,
  ) async {
    try {
      await ArtisanAPI.updateProgress(
        jobId: event.jobId,
        data: {'notes': event.notes},
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: WorkExecutionStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
