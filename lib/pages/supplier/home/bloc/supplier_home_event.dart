// ── Supplier Home BLoC Events ──
import 'package:equatable/equatable.dart';

abstract class SupplierHomeEvent extends Equatable {
  const SupplierHomeEvent();

  @override
  List<Object?> get props => [];
}

class SupplierHomeLoaded extends SupplierHomeEvent {
  const SupplierHomeLoaded();
}

class SupplierHomeRefreshed extends SupplierHomeEvent {
  const SupplierHomeRefreshed();
}
