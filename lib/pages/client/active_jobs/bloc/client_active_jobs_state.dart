import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ClientActiveJobsStatus { initial, loading, loaded, error }

class ClientActiveJobsState extends Equatable {
  final ClientActiveJobsStatus status;
  final List<Job> jobs;
  final String? errorMessage;

  const ClientActiveJobsState({
    this.status = ClientActiveJobsStatus.initial,
    this.jobs = const [],
    this.errorMessage,
  });

  ClientActiveJobsState copyWith({
    ClientActiveJobsStatus? status,
    List<Job>? jobs,
    String? errorMessage,
  }) {
    return ClientActiveJobsState(
      status: status ?? this.status,
      jobs: jobs ?? this.jobs,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, jobs, errorMessage];
}
