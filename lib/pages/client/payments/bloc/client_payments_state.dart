import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ClientPaymentsStatus { initial, loading, loaded, error }

class ClientPaymentsState extends Equatable {
  final ClientPaymentsStatus status;
  final List<PaymentRecord> payments;
  final int page;
  final bool hasMore;
  final String? errorMessage;

  const ClientPaymentsState({
    this.status = ClientPaymentsStatus.initial,
    this.payments = const [],
    this.page = 1,
    this.hasMore = true,
    this.errorMessage,
  });

  ClientPaymentsState copyWith({
    ClientPaymentsStatus? status,
    List<PaymentRecord>? payments,
    int? page,
    bool? hasMore,
    String? errorMessage,
  }) {
    return ClientPaymentsState(
      status: status ?? this.status,
      payments: payments ?? this.payments,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, payments, page, hasMore, errorMessage];
}
