import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/apis.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'supplier_orders_event.dart';
import 'supplier_orders_state.dart';

class SupplierOrdersBloc
    extends Bloc<SupplierOrdersEvent, SupplierOrdersState> {
  SupplierOrdersBloc() : super(const SupplierOrdersState()) {
    on<SupplierOrdersLoaded>(_onLoaded);
    on<SupplierOrdersRefreshed>(_onRefreshed);
    on<SupplierOrdersFilterChanged>(_onFilterChanged);
  }

  Future<void> _onLoaded(
    SupplierOrdersLoaded event,
    Emitter<SupplierOrdersState> emit,
  ) async {
    emit(state.copyWith(status: SupplierOrdersStatus.loading));
    try {
      final raw = await SupplierAPI.getOrders();
      final orders = raw
          .whereType<Map<String, dynamic>>()
          .map((e) => SupplierOrder.fromJson(e))
          .toList();
      emit(state.copyWith(
        status: SupplierOrdersStatus.loaded,
        orders: orders,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: SupplierOrdersStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onRefreshed(
    SupplierOrdersRefreshed event,
    Emitter<SupplierOrdersState> emit,
  ) async {
    add(const SupplierOrdersLoaded());
  }

  void _onFilterChanged(
    SupplierOrdersFilterChanged event,
    Emitter<SupplierOrdersState> emit,
  ) {
    emit(state.copyWith(statusFilter: event.statusFilter ?? ''));
  }
}
