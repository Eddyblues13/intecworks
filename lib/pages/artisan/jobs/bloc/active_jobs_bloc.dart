import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'active_jobs_event.dart';
import 'active_jobs_state.dart';

class ActiveJobsBloc extends Bloc<ActiveJobsEvent, ActiveJobsState> {
  ActiveJobsBloc() : super(const ActiveJobsState()) {
    on<ActiveJobsLoaded>(_onLoaded);
    on<ActiveJobsRefreshed>(_onRefreshed);
  }

  Future<void> _onLoaded(
    ActiveJobsLoaded event,
    Emitter<ActiveJobsState> emit,
  ) async {
    emit(state.copyWith(status: ActiveJobsStatus.loading));
    try {
      final json = await ArtisanAPI.getActiveJobs();
      final jobs = json
          .whereType<Map<String, dynamic>>()
          .map((e) => Job.fromJson(e))
          .toList();
      emit(state.copyWith(status: ActiveJobsStatus.loaded, jobs: jobs));
    } catch (e) {
      emit(
        state.copyWith(
          status: ActiveJobsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    ActiveJobsRefreshed event,
    Emitter<ActiveJobsState> emit,
  ) async {
    add(const ActiveJobsLoaded());
  }
}
