// ── Verification BLoC State ──
import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

enum VerificationFormStatus { initial, loading, success, error }

class VerificationState extends Equatable {
  final VerificationFormStatus formStatus;
  final VerificationStatus accountStatus;
  final String? idDocumentPath;
  final String? certificationPath;
  final String? portfolioImagePath;
  final String? rejectionReason;
  final String? errorMessage;

  const VerificationState({
    this.formStatus = VerificationFormStatus.initial,
    this.accountStatus = VerificationStatus.draft,
    this.idDocumentPath,
    this.certificationPath,
    this.portfolioImagePath,
    this.rejectionReason,
    this.errorMessage,
  });

  VerificationState copyWith({
    VerificationFormStatus? formStatus,
    VerificationStatus? accountStatus,
    String? idDocumentPath,
    String? certificationPath,
    String? portfolioImagePath,
    String? rejectionReason,
    String? errorMessage,
  }) {
    return VerificationState(
      formStatus: formStatus ?? this.formStatus,
      accountStatus: accountStatus ?? this.accountStatus,
      idDocumentPath: idDocumentPath ?? this.idDocumentPath,
      certificationPath: certificationPath ?? this.certificationPath,
      portfolioImagePath: portfolioImagePath ?? this.portfolioImagePath,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    formStatus,
    accountStatus,
    idDocumentPath,
    certificationPath,
    portfolioImagePath,
    rejectionReason,
    errorMessage,
  ];
}
