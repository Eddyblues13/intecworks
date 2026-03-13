import 'package:equatable/equatable.dart';

abstract class IncomingJobsEvent extends Equatable {
  const IncomingJobsEvent();
  @override
  List<Object?> get props => [];
}

class IncomingJobsLoaded extends IncomingJobsEvent {
  const IncomingJobsLoaded();
}

class IncomingJobsRefreshed extends IncomingJobsEvent {
  const IncomingJobsRefreshed();
}

class IncomingJobResponded extends IncomingJobsEvent {
  final String jobId;
  final bool accepted;
  const IncomingJobResponded({required this.jobId, required this.accepted});
  @override
  List<Object?> get props => [jobId, accepted];
}
