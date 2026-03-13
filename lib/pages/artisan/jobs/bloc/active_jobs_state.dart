import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ActiveJobsStatus { initial, loading, loaded, error }

class ActiveJobsState extends Equatable {
  final ActiveJobsStatus status;
  final List<Job> jobs;
  final String? errorMessage;

  const ActiveJobsState({
    this.status = ActiveJobsStatus.initial,
    this.jobs = const [],
    this.errorMessage,
  });

  ActiveJobsState copyWith({
    ActiveJobsStatus? status,
    List<Job>? jobs,
    String? errorMessage,
  }) {
    return ActiveJobsState(
      status: status ?? this.status,
      jobs: jobs ?? this.jobs,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, jobs, errorMessage];
}
