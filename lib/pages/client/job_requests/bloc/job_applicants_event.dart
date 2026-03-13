import 'package:equatable/equatable.dart';

abstract class JobApplicantsEvent extends Equatable {
  const JobApplicantsEvent();
  @override
  List<Object?> get props => [];
}

class JobApplicantsLoaded extends JobApplicantsEvent {
  final String jobId;
  const JobApplicantsLoaded(this.jobId);
  @override
  List<Object?> get props => [jobId];
}

class JobApplicantAccepted extends JobApplicantsEvent {
  final String jobId;
  final String artisanId;
  const JobApplicantAccepted({required this.jobId, required this.artisanId});
  @override
  List<Object?> get props => [jobId, artisanId];
}

class JobApplicantRejected extends JobApplicantsEvent {
  final String jobId;
  final String artisanId;
  const JobApplicantRejected({required this.jobId, required this.artisanId});
  @override
  List<Object?> get props => [jobId, artisanId];
}
