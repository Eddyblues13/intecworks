import 'package:equatable/equatable.dart';

abstract class ClientPaymentsEvent extends Equatable {
  const ClientPaymentsEvent();
  @override
  List<Object?> get props => [];
}

class ClientPaymentsLoaded extends ClientPaymentsEvent {}

class ClientPaymentsRefreshed extends ClientPaymentsEvent {}

class ClientPaymentsLoadMore extends ClientPaymentsEvent {}
