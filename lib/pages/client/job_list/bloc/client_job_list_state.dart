import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ClientJobListStatus { initial, loading, loaded, error }

class ClientJobListState extends Equatable {
  final ClientJobListStatus status;
  final List<Job> jobs;
  final String? activeFilter; // null = all
  final String? errorMessage;

  const ClientJobListState({
    this.status = ClientJobListStatus.initial,
    this.jobs = const [],
    this.activeFilter,
    this.errorMessage,
  });

  ClientJobListState copyWith({
    ClientJobListStatus? status,
    List<Job>? jobs,
    String? activeFilter,
    String? errorMessage,
    bool clearFilter = false,
  }) {
    return ClientJobListState(
      status: status ?? this.status,
      jobs: jobs ?? this.jobs,
      activeFilter: clearFilter ? null : (activeFilter ?? this.activeFilter),
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, jobs, activeFilter, errorMessage];
}
