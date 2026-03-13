import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum SupplierQuoteFormStatus { initial, submitting, submitted, error }

class SupplierQuoteState extends Equatable {
  final SupplierQuoteFormStatus status;
  final List<SupplierQuoteItem> items;
  final double deliveryFee;
  final int estimatedDeliveryDays;
  final String notes;
  final String? errorMessage;

  const SupplierQuoteState({
    this.status = SupplierQuoteFormStatus.initial,
    this.items = const [],
    this.deliveryFee = 0.0,
    this.estimatedDeliveryDays = 1,
    this.notes = '',
    this.errorMessage,
  });

  double get totalAmount =>
      items.fold(0.0, (sum, i) => sum + (i.unitPrice * i.quantity));

  double get grandTotal => totalAmount + deliveryFee;

  SupplierQuoteState copyWith({
    SupplierQuoteFormStatus? status,
    List<SupplierQuoteItem>? items,
    double? deliveryFee,
    int? estimatedDeliveryDays,
    String? notes,
    String? errorMessage,
  }) {
    return SupplierQuoteState(
      status: status ?? this.status,
      items: items ?? this.items,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      estimatedDeliveryDays:
          estimatedDeliveryDays ?? this.estimatedDeliveryDays,
      notes: notes ?? this.notes,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        items,
        deliveryFee,
        estimatedDeliveryDays,
        notes,
        errorMessage,
      ];
}
