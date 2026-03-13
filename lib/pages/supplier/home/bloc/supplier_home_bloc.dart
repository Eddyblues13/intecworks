// ── Supplier Home BLoC ──
import 'package:flutter_bloc/flutter_bloc.dart';
import 'supplier_home_event.dart';
import 'supplier_home_state.dart';

class SupplierHomeBloc extends Bloc<SupplierHomeEvent, SupplierHomeState> {
  SupplierHomeBloc() : super(const SupplierHomeState()) {
    on<SupplierHomeLoaded>(_onLoaded);
    on<SupplierHomeRefreshed>(_onRefreshed);
  }

  Future<void> _onLoaded(
    SupplierHomeLoaded event,
    Emitter<SupplierHomeState> emit,
  ) async {
    emit(state.copyWith(status: SupplierHomeStatus.loading));
    try {
      // TODO: Fetch supplier profile, pending material requests, active orders
      await Future.delayed(const Duration(seconds: 1));
      emit(
        state.copyWith(
          status: SupplierHomeStatus.loaded,
          pendingRequests: [],
          activeOrders: [],
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SupplierHomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    SupplierHomeRefreshed event,
    Emitter<SupplierHomeState> emit,
  ) async {
    add(const SupplierHomeLoaded());
  }
}
