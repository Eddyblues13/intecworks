import 'package:equatable/equatable.dart';

abstract class SupplierOrdersEvent extends Equatable {
  const SupplierOrdersEvent();
  @override
  List<Object?> get props => [];
}

class SupplierOrdersLoaded extends SupplierOrdersEvent {
  const SupplierOrdersLoaded();
}

class SupplierOrdersRefreshed extends SupplierOrdersEvent {
  const SupplierOrdersRefreshed();
}

class SupplierOrdersFilterChanged extends SupplierOrdersEvent {
  final String? statusFilter;
  const SupplierOrdersFilterChanged(this.statusFilter);
  @override
  List<Object?> get props => [statusFilter];
}
