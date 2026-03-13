import 'package:equatable/equatable.dart';

enum WorkExecutionStatus { initial, starting, inProgress, error }

class WorkExecutionState extends Equatable {
  final WorkExecutionStatus status;
  final String? errorMessage;

  const WorkExecutionState({
    this.status = WorkExecutionStatus.initial,
    this.errorMessage,
  });

  WorkExecutionState copyWith({
    WorkExecutionStatus? status,
    String? errorMessage,
  }) {
    return WorkExecutionState(
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
