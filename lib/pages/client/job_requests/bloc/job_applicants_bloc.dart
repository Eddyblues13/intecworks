import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'job_applicants_event.dart';
import 'job_applicants_state.dart';

class JobApplicantsBloc extends Bloc<JobApplicantsEvent, JobApplicantsState> {
  JobApplicantsBloc() : super(const JobApplicantsState()) {
    on<JobApplicantsLoaded>(_onLoaded);
    on<JobApplicantAccepted>(_onAccepted);
    on<JobApplicantRejected>(_onRejected);
  }

  Future<void> _onLoaded(
    JobApplicantsLoaded event,
    Emitter<JobApplicantsState> emit,
  ) async {
    emit(state.copyWith(status: JobApplicantsStatus.loading));
    try {
      final json = await ClientAPI.getJobApplicants(event.jobId);
      final applicants = json
          .whereType<Map<String, dynamic>>()
          .map((e) => PublicArtisan.fromJson(e))
          .toList();
      emit(
        state.copyWith(
          status: JobApplicantsStatus.loaded,
          applicants: applicants,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: JobApplicantsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onAccepted(
    JobApplicantAccepted event,
    Emitter<JobApplicantsState> emit,
  ) async {
    emit(state.copyWith(status: JobApplicantsStatus.acting));
    try {
      await ClientAPI.acceptArtisan(
        jobId: event.jobId,
        artisanId: event.artisanId,
      );
      add(JobApplicantsLoaded(event.jobId));
    } catch (e) {
      emit(
        state.copyWith(
          status: JobApplicantsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRejected(
    JobApplicantRejected event,
    Emitter<JobApplicantsState> emit,
  ) async {
    emit(state.copyWith(status: JobApplicantsStatus.acting));
    try {
      await ClientAPI.rejectArtisan(
        jobId: event.jobId,
        artisanId: event.artisanId,
      );
      add(JobApplicantsLoaded(event.jobId));
    } catch (e) {
      emit(
        state.copyWith(
          status: JobApplicantsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
