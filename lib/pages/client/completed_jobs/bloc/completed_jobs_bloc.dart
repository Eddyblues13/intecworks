import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'completed_jobs_event.dart';
import 'completed_jobs_state.dart';

class CompletedJobsBloc extends Bloc<CompletedJobsEvent, CompletedJobsState> {
  CompletedJobsBloc() : super(const CompletedJobsState()) {
    on<CompletedJobsLoaded>(_onLoaded);
    on<CompletedJobsRefreshed>(_onLoaded);
  }

  Future<void> _onLoaded(
    CompletedJobsEvent event,
    Emitter<CompletedJobsState> emit,
  ) async {
    emit(state.copyWith(status: CompletedJobsStatus.loading));
    try {
      final json = await ClientAPI.getMyJobs(status: 'completed');
      final jobs = json
          .whereType<Map<String, dynamic>>()
          .map((e) => Job.fromJson(e))
          .toList();
      emit(state.copyWith(status: CompletedJobsStatus.loaded, jobs: jobs));
    } catch (e) {
      emit(
        state.copyWith(
          status: CompletedJobsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
