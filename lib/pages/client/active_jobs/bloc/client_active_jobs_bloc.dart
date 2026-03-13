import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'client_active_jobs_event.dart';
import 'client_active_jobs_state.dart';

class ClientActiveJobsBloc
    extends Bloc<ClientActiveJobsEvent, ClientActiveJobsState> {
  ClientActiveJobsBloc() : super(const ClientActiveJobsState()) {
    on<ClientActiveJobsLoaded>(_onLoaded);
    on<ClientActiveJobsRefreshed>(_onLoaded);
  }

  Future<void> _onLoaded(
    ClientActiveJobsEvent event,
    Emitter<ClientActiveJobsState> emit,
  ) async {
    emit(state.copyWith(status: ClientActiveJobsStatus.loading));
    try {
      final json = await ClientAPI.getMyJobs(status: 'active');
      final jobs = json
          .whereType<Map<String, dynamic>>()
          .map((e) => Job.fromJson(e))
          .toList();
      emit(state.copyWith(status: ClientActiveJobsStatus.loaded, jobs: jobs));
    } catch (e) {
      emit(
        state.copyWith(
          status: ClientActiveJobsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
