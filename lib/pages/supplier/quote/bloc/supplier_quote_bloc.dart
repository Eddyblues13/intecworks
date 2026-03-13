import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/apis.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'supplier_quote_event.dart';
import 'supplier_quote_state.dart';

class SupplierQuoteBloc extends Bloc<SupplierQuoteEvent, SupplierQuoteState> {
  SupplierQuoteBloc() : super(const SupplierQuoteState()) {
    on<SupplierQuoteItemAdded>(_onItemAdded);
    on<SupplierQuoteItemRemoved>(_onItemRemoved);
    on<SupplierQuoteDeliveryFeeChanged>(_onDeliveryFeeChanged);
    on<SupplierQuoteDeliveryDaysChanged>(_onDeliveryDaysChanged);
    on<SupplierQuoteNotesChanged>(_onNotesChanged);
    on<SupplierQuoteSubmitted>(_onSubmitted);
  }

  void _onItemAdded(
    SupplierQuoteItemAdded event,
    Emitter<SupplierQuoteState> emit,
  ) {
    final newItem = SupplierQuoteItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: event.name,
      quantity: event.quantity,
      unit: event.unit,
      unitPrice: event.unitPrice,
      totalPrice: event.unitPrice * event.quantity,
    );
    emit(state.copyWith(items: [...state.items, newItem]));
  }

  void _onItemRemoved(
    SupplierQuoteItemRemoved event,
    Emitter<SupplierQuoteState> emit,
  ) {
    final items = List<SupplierQuoteItem>.from(state.items);
    if (event.index >= 0 && event.index < items.length) {
      items.removeAt(event.index);
      emit(state.copyWith(items: items));
    }
  }

  void _onDeliveryFeeChanged(
    SupplierQuoteDeliveryFeeChanged event,
    Emitter<SupplierQuoteState> emit,
  ) {
    emit(state.copyWith(deliveryFee: event.fee));
  }

  void _onDeliveryDaysChanged(
    SupplierQuoteDeliveryDaysChanged event,
    Emitter<SupplierQuoteState> emit,
  ) {
    emit(state.copyWith(estimatedDeliveryDays: event.days));
  }

  void _onNotesChanged(
    SupplierQuoteNotesChanged event,
    Emitter<SupplierQuoteState> emit,
  ) {
    emit(state.copyWith(notes: event.notes));
  }

  Future<void> _onSubmitted(
    SupplierQuoteSubmitted event,
    Emitter<SupplierQuoteState> emit,
  ) async {
    emit(state.copyWith(status: SupplierQuoteFormStatus.submitting));
    try {
      await SupplierAPI.createQuote(
        requestId: event.requestId,
        data: {
          'items': state.items
              .map((i) => {
                    'name': i.name,
                    'quantity': i.quantity,
                    'unit': i.unit,
                    'unit_price': i.unitPrice,
                  })
              .toList(),
          'delivery_fee': state.deliveryFee,
          'estimated_delivery_days': state.estimatedDeliveryDays,
          'notes': state.notes,
        },
      );
      emit(state.copyWith(status: SupplierQuoteFormStatus.submitted));
    } catch (e) {
      emit(state.copyWith(
        status: SupplierQuoteFormStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }
}
