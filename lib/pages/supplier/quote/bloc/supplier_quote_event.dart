import 'package:equatable/equatable.dart';

abstract class SupplierQuoteEvent extends Equatable {
  const SupplierQuoteEvent();
  @override
  List<Object?> get props => [];
}

class SupplierQuoteItemAdded extends SupplierQuoteEvent {
  final String name;
  final int quantity;
  final String? unit;
  final double unitPrice;

  const SupplierQuoteItemAdded({
    required this.name,
    required this.quantity,
    this.unit,
    required this.unitPrice,
  });

  @override
  List<Object?> get props => [name, quantity, unit, unitPrice];
}

class SupplierQuoteItemRemoved extends SupplierQuoteEvent {
  final int index;
  const SupplierQuoteItemRemoved(this.index);
  @override
  List<Object?> get props => [index];
}

class SupplierQuoteDeliveryFeeChanged extends SupplierQuoteEvent {
  final double fee;
  const SupplierQuoteDeliveryFeeChanged(this.fee);
  @override
  List<Object?> get props => [fee];
}

class SupplierQuoteDeliveryDaysChanged extends SupplierQuoteEvent {
  final int days;
  const SupplierQuoteDeliveryDaysChanged(this.days);
  @override
  List<Object?> get props => [days];
}

class SupplierQuoteNotesChanged extends SupplierQuoteEvent {
  final String notes;
  const SupplierQuoteNotesChanged(this.notes);
  @override
  List<Object?> get props => [notes];
}

class SupplierQuoteSubmitted extends SupplierQuoteEvent {
  final String requestId;
  const SupplierQuoteSubmitted(this.requestId);
  @override
  List<Object?> get props => [requestId];
}
