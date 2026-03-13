import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'client_payments_event.dart';
import 'client_payments_state.dart';

class ClientPaymentsBloc
    extends Bloc<ClientPaymentsEvent, ClientPaymentsState> {
  ClientPaymentsBloc() : super(const ClientPaymentsState()) {
    on<ClientPaymentsLoaded>(_onLoaded);
    on<ClientPaymentsRefreshed>(_onRefreshed);
    on<ClientPaymentsLoadMore>(_onLoadMore);
  }

  Future<void> _onLoaded(
    ClientPaymentsLoaded event,
    Emitter<ClientPaymentsState> emit,
  ) async {
    emit(state.copyWith(status: ClientPaymentsStatus.loading));
    try {
      final json = await ClientAPI.getPaymentHistory(page: 1);
      final payments = json
          .whereType<Map<String, dynamic>>()
          .map((e) => PaymentRecord.fromJson(e))
          .toList();
      emit(
        state.copyWith(
          status: ClientPaymentsStatus.loaded,
          payments: payments,
          page: 1,
          hasMore: payments.length >= 20,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ClientPaymentsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    ClientPaymentsRefreshed event,
    Emitter<ClientPaymentsState> emit,
  ) async {
    add(ClientPaymentsLoaded());
  }

  Future<void> _onLoadMore(
    ClientPaymentsLoadMore event,
    Emitter<ClientPaymentsState> emit,
  ) async {
    if (!state.hasMore) return;
    try {
      final nextPage = state.page + 1;
      final json = await ClientAPI.getPaymentHistory(page: nextPage);
      final more = json
          .whereType<Map<String, dynamic>>()
          .map((e) => PaymentRecord.fromJson(e))
          .toList();
      emit(
        state.copyWith(
          payments: [...state.payments, ...more],
          page: nextPage,
          hasMore: more.length >= 20,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ClientPaymentsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
