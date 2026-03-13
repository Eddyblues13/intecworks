import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum IncomingJobsStatus { initial, loading, loaded, error }

class IncomingJobsState extends Equatable {
  final IncomingJobsStatus status;
  final List<Job> jobs;
  final String? errorMessage;

  const IncomingJobsState({
    this.status = IncomingJobsStatus.initial,
    this.jobs = const [],
    this.errorMessage,
  });

  IncomingJobsState copyWith({
    IncomingJobsStatus? status,
    List<Job>? jobs,
    String? errorMessage,
  }) {
    return IncomingJobsState(
      status: status ?? this.status,
      jobs: jobs ?? this.jobs,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, jobs, errorMessage];
}
