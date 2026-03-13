import 'package:equatable/equatable.dart';

abstract class WorkExecutionEvent extends Equatable {
  const WorkExecutionEvent();
  @override
  List<Object?> get props => [];
}

class WorkStarted extends WorkExecutionEvent {
  final String jobId;
  const WorkStarted(this.jobId);
  @override
  List<Object?> get props => [jobId];
}

class WorkProgressUpdated extends WorkExecutionEvent {
  final String jobId;
  final String notes;
  const WorkProgressUpdated({required this.jobId, required this.notes});
  @override
  List<Object?> get props => [jobId, notes];
}
