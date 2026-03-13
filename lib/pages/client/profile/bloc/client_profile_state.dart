import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ClientProfileStatus { initial, loading, loaded, updating, updated, error }

class ClientProfileState extends Equatable {
  final ClientProfileStatus status;
  final User? user;
  final String? errorMessage;

  const ClientProfileState({
    this.status = ClientProfileStatus.initial,
    this.user,
    this.errorMessage,
  });

  ClientProfileState copyWith({
    ClientProfileStatus? status,
    User? user,
    String? errorMessage,
  }) {
    return ClientProfileState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, user, errorMessage];
}
