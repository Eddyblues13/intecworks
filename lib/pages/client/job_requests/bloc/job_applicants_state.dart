import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum JobApplicantsStatus { initial, loading, loaded, acting, error }

class JobApplicantsState extends Equatable {
  final JobApplicantsStatus status;
  final List<PublicArtisan> applicants;
  final String? errorMessage;

  const JobApplicantsState({
    this.status = JobApplicantsStatus.initial,
    this.applicants = const [],
    this.errorMessage,
  });

  JobApplicantsState copyWith({
    JobApplicantsStatus? status,
    List<PublicArtisan>? applicants,
    String? errorMessage,
  }) {
    return JobApplicantsState(
      status: status ?? this.status,
      applicants: applicants ?? this.applicants,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, applicants, errorMessage];
}
