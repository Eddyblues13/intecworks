import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum IncomingRequestsStatus { initial, loading, loaded, error }

class IncomingRequestsState extends Equatable {
  final IncomingRequestsStatus status;
  final List<MaterialRequest> requests;
  final String? errorMessage;

  const IncomingRequestsState({
    this.status = IncomingRequestsStatus.initial,
    this.requests = const [],
    this.errorMessage,
  });

  IncomingRequestsState copyWith({
    IncomingRequestsStatus? status,
    List<MaterialRequest>? requests,
    String? errorMessage,
  }) {
    return IncomingRequestsState(
      status: status ?? this.status,
      requests: requests ?? this.requests,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, requests, errorMessage];
}
