// ── Supplier Home BLoC State ──
import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum SupplierHomeStatus { initial, loading, loaded, error }

class SupplierHomeState extends Equatable {
  final SupplierHomeStatus status;
  final List<SupplierOrder> pendingRequests;
  final List<SupplierOrder> activeOrders;
  final SupplierProfile? profile;
  final String? errorMessage;

  const SupplierHomeState({
    this.status = SupplierHomeStatus.initial,
    this.pendingRequests = const [],
    this.activeOrders = const [],
    this.profile,
    this.errorMessage,
  });

  SupplierHomeState copyWith({
    SupplierHomeStatus? status,
    List<SupplierOrder>? pendingRequests,
    List<SupplierOrder>? activeOrders,
    SupplierProfile? profile,
    String? errorMessage,
  }) {
    return SupplierHomeState(
      status: status ?? this.status,
      pendingRequests: pendingRequests ?? this.pendingRequests,
      activeOrders: activeOrders ?? this.activeOrders,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    pendingRequests,
    activeOrders,
    profile,
    errorMessage,
  ];
}
