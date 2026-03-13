// ── Verification BLoC ──
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/verification_api.dart';
import 'package:intecworks/common/enums/enums.dart';
import 'package:intecworks/global.dart';
import 'verification_event.dart';
import 'verification_state.dart';

class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
  VerificationBloc() : super(const VerificationState()) {
    on<VerificationDocumentsUploaded>(_onDocsUploaded);
    on<VerificationSubmitted>(_onSubmitted);
    on<VerificationStatusChecked>(_onStatusChecked);
    on<VerificationResubmitted>(_onResubmitted);
  }

  void _onDocsUploaded(
    VerificationDocumentsUploaded event,
    Emitter<VerificationState> emit,
  ) {
    emit(
      state.copyWith(
        idDocumentPath: event.idDocumentPath.isNotEmpty
            ? event.idDocumentPath
            : state.idDocumentPath,
        certificationPath: event.certificationPath ?? state.certificationPath,
        portfolioImagePath:
            event.portfolioImagePath ?? state.portfolioImagePath,
      ),
    );
  }

  Future<void> _onSubmitted(
    VerificationSubmitted event,
    Emitter<VerificationState> emit,
  ) async {
    emit(state.copyWith(formStatus: VerificationFormStatus.loading));
    try {
      print('VerificationBloc: starting submit...');
      print('  idDocumentPath: ${state.idDocumentPath}');
      print('  certificationPath: ${state.certificationPath}');
      print('  portfolioImagePath: ${state.portfolioImagePath}');
      await VerificationAPI.submit(
        idDocumentPath: state.idDocumentPath ?? '',
        certificationPath: state.certificationPath,
        portfolioImagePath: state.portfolioImagePath,
      );
      print('VerificationBloc: submit SUCCESS');
      // Update the locally cached user profile so the splash gate
      // knows to route to the pending page on next launch.
      final user = Global.storageService.getUserProfile();
      if (user != null) {
        await Global.storageService.setUserProfile(
          user.copyWith(
            accountStatus: VerificationStatus.verificationUnderReview,
          ),
        );
      }
      emit(
        state.copyWith(
          formStatus: VerificationFormStatus.success,
          accountStatus: VerificationStatus.verificationUnderReview,
        ),
      );
    } catch (e, st) {
      print('VerificationBloc: submit FAILED → $e');
      print('VerificationBloc: stacktrace → $st');
      emit(
        state.copyWith(
          formStatus: VerificationFormStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onStatusChecked(
    VerificationStatusChecked event,
    Emitter<VerificationState> emit,
  ) async {
    emit(state.copyWith(formStatus: VerificationFormStatus.loading));
    try {
      final response = await VerificationAPI.checkStatus();
      final statusStr = response['status'] as String? ?? '';
      final reason = response['rejectionReason'] as String?;
      final status = VerificationStatus.values.firstWhere(
        (e) => e.name == statusStr,
        orElse: () => VerificationStatus.verificationUnderReview,
      );
      // Persist the server-returned status locally so the splash gate
      // routes correctly on next launch.
      final user = Global.storageService.getUserProfile();
      if (user != null) {
        await Global.storageService.setUserProfile(
          user.copyWith(accountStatus: status),
        );
      }
      emit(
        state.copyWith(
          formStatus: VerificationFormStatus.success,
          accountStatus: status,
          rejectionReason: reason,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          formStatus: VerificationFormStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onResubmitted(
    VerificationResubmitted event,
    Emitter<VerificationState> emit,
  ) async {
    emit(state.copyWith(formStatus: VerificationFormStatus.loading));
    try {
      await VerificationAPI.resubmit(
        idDocumentPath: event.idDocumentPath,
        certificationPath: event.certificationPath,
      );
      // Update locally cached profile
      final user = Global.storageService.getUserProfile();
      if (user != null) {
        await Global.storageService.setUserProfile(
          user.copyWith(
            accountStatus: VerificationStatus.verificationUnderReview,
          ),
        );
      }
      emit(
        state.copyWith(
          formStatus: VerificationFormStatus.success,
          accountStatus: VerificationStatus.verificationUnderReview,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          formStatus: VerificationFormStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
