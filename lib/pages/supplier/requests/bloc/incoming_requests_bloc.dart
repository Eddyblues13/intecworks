import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/apis.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'incoming_requests_event.dart';
import 'incoming_requests_state.dart';

class IncomingRequestsBloc
    extends Bloc<IncomingRequestsEvent, IncomingRequestsState> {
  IncomingRequestsBloc() : super(const IncomingRequestsState()) {
    on<IncomingRequestsLoaded>(_onLoaded);
    on<IncomingRequestsRefreshed>(_onRefreshed);
  }

  Future<void> _onLoaded(
    IncomingRequestsLoaded event,
    Emitter<IncomingRequestsState> emit,
  ) async {
    emit(state.copyWith(status: IncomingRequestsStatus.loading));
    try {
      final raw = await SupplierAPI.getIncomingRequests();
      final requests = raw
          .whereType<Map<String, dynamic>>()
          .map((e) => MaterialRequest.fromJson(e))
          .toList();
      emit(state.copyWith(
        status: IncomingRequestsStatus.loaded,
        requests: requests,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: IncomingRequestsStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onRefreshed(
    IncomingRequestsRefreshed event,
    Emitter<IncomingRequestsState> emit,
  ) async {
    add(const IncomingRequestsLoaded());
  }
}
