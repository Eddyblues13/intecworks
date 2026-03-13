import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'client_job_list_event.dart';
import 'client_job_list_state.dart';

class ClientJobListBloc extends Bloc<ClientJobListEvent, ClientJobListState> {
  ClientJobListBloc() : super(const ClientJobListState()) {
    on<ClientJobListLoaded>(_onLoaded);
    on<ClientJobListRefreshed>(_onLoaded);
    on<ClientJobListFilterChanged>(_onFilterChanged);
  }

  Future<void> _onLoaded(
    ClientJobListEvent event,
    Emitter<ClientJobListState> emit,
  ) async {
    emit(state.copyWith(status: ClientJobListStatus.loading));
    try {
      final json = await ClientAPI.getMyJobs(status: state.activeFilter);
      final jobs = json
          .whereType<Map<String, dynamic>>()
          .map((e) => Job.fromJson(e))
          .toList();
      emit(state.copyWith(status: ClientJobListStatus.loaded, jobs: jobs));
    } catch (e) {
      emit(
        state.copyWith(
          status: ClientJobListStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onFilterChanged(
    ClientJobListFilterChanged event,
    Emitter<ClientJobListState> emit,
  ) async {
    emit(
      state.copyWith(
        activeFilter: event.status,
        clearFilter: event.status == null,
      ),
    );
    add(ClientJobListLoaded());
  }
}
