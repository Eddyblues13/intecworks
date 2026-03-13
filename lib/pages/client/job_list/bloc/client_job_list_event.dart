import 'package:equatable/equatable.dart';

abstract class ClientJobListEvent extends Equatable {
  const ClientJobListEvent();
  @override
  List<Object?> get props => [];
}

class ClientJobListLoaded extends ClientJobListEvent {}

class ClientJobListRefreshed extends ClientJobListEvent {}

class ClientJobListFilterChanged extends ClientJobListEvent {
  final String? status;
  const ClientJobListFilterChanged(this.status);
  @override
  List<Object?> get props => [status];
}
