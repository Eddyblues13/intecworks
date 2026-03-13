import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum SupplierOrdersStatus { initial, loading, loaded, error }

class SupplierOrdersState extends Equatable {
  final SupplierOrdersStatus status;
  final List<SupplierOrder> orders;
  final String? statusFilter;
  final String? errorMessage;

  const SupplierOrdersState({
    this.status = SupplierOrdersStatus.initial,
    this.orders = const [],
    this.statusFilter,
    this.errorMessage,
  });

  List<SupplierOrder> get filteredOrders {
    if (statusFilter == null || statusFilter!.isEmpty) return orders;
    return orders.where((o) => o.status.name == statusFilter).toList();
  }

  SupplierOrdersState copyWith({
    SupplierOrdersStatus? status,
    List<SupplierOrder>? orders,
    String? statusFilter,
    String? errorMessage,
  }) {
    return SupplierOrdersState(
      status: status ?? this.status,
      orders: orders ?? this.orders,
      statusFilter: statusFilter ?? this.statusFilter,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, orders, statusFilter, errorMessage];
}
