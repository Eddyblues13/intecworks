import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'incoming_jobs_event.dart';
import 'incoming_jobs_state.dart';

class IncomingJobsBloc extends Bloc<IncomingJobsEvent, IncomingJobsState> {
  IncomingJobsBloc() : super(const IncomingJobsState()) {
    on<IncomingJobsLoaded>(_onLoaded);
    on<IncomingJobsRefreshed>(_onRefreshed);
    on<IncomingJobResponded>(_onResponded);
  }

  Future<void> _onLoaded(
    IncomingJobsLoaded event,
    Emitter<IncomingJobsState> emit,
  ) async {
    emit(state.copyWith(status: IncomingJobsStatus.loading));
    try {
      final json = await ArtisanAPI.getNearbyJobs();
      final jobs = json
          .whereType<Map<String, dynamic>>()
          .map((e) => Job.fromJson(e))
          .toList();
      emit(state.copyWith(status: IncomingJobsStatus.loaded, jobs: jobs));
    } catch (e) {
      emit(
        state.copyWith(
          status: IncomingJobsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    IncomingJobsRefreshed event,
    Emitter<IncomingJobsState> emit,
  ) async {
    add(const IncomingJobsLoaded());
  }

  Future<void> _onResponded(
    IncomingJobResponded event,
    Emitter<IncomingJobsState> emit,
  ) async {
    try {
      if (event.accepted) {
        await ArtisanAPI.acceptJob(event.jobId);
      } else {
        await ArtisanAPI.declineJob(event.jobId);
      }
      add(const IncomingJobsLoaded());
    } catch (e) {
      emit(
        state.copyWith(
          status: IncomingJobsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
