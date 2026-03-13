import 'package:equatable/equatable.dart';

abstract class InspectionEvent extends Equatable {
  const InspectionEvent();
  @override
  List<Object?> get props => [];
}

class InspectionFindingsChanged extends InspectionEvent {
  final String findings;
  const InspectionFindingsChanged(this.findings);
  @override
  List<Object?> get props => [findings];
}

class InspectionEstimatedDaysChanged extends InspectionEvent {
  final int days;
  const InspectionEstimatedDaysChanged(this.days);
  @override
  List<Object?> get props => [days];
}

class InspectionImageAdded extends InspectionEvent {
  final String imageUrl;
  const InspectionImageAdded(this.imageUrl);
  @override
  List<Object?> get props => [imageUrl];
}

class InspectionImageRemoved extends InspectionEvent {
  final int index;
  const InspectionImageRemoved(this.index);
  @override
  List<Object?> get props => [index];
}

class InspectionSubmitted extends InspectionEvent {
  final String jobId;
  const InspectionSubmitted(this.jobId);
  @override
  List<Object?> get props => [jobId];
}
