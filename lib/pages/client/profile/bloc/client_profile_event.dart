import 'package:equatable/equatable.dart';

abstract class ClientProfileEvent extends Equatable {
  const ClientProfileEvent();
  @override
  List<Object?> get props => [];
}

class ClientProfileLoaded extends ClientProfileEvent {}

class ClientProfileUpdated extends ClientProfileEvent {
  final Map<String, dynamic> data;
  const ClientProfileUpdated(this.data);
  @override
  List<Object?> get props => [data];
}
