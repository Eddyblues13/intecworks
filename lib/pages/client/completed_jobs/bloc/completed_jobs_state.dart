import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum CompletedJobsStatus { initial, loading, loaded, error }

class CompletedJobsState extends Equatable {
  final CompletedJobsStatus status;
  final List<Job> jobs;
  final String? errorMessage;

  const CompletedJobsState({
    this.status = CompletedJobsStatus.initial,
    this.jobs = const [],
    this.errorMessage,
  });

  CompletedJobsState copyWith({
    CompletedJobsStatus? status,
    List<Job>? jobs,
    String? errorMessage,
  }) {
    return CompletedJobsState(
      status: status ?? this.status,
      jobs: jobs ?? this.jobs,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, jobs, errorMessage];
}
