// ── Verification BLoC Events ──
import 'package:equatable/equatable.dart';

abstract class VerificationEvent extends Equatable {
  const VerificationEvent();

  @override
  List<Object?> get props => [];
}

class VerificationDocumentsUploaded extends VerificationEvent {
  final String idDocumentPath;
  final String? certificationPath;
  final String? portfolioImagePath;

  const VerificationDocumentsUploaded({
    required this.idDocumentPath,
    this.certificationPath,
    this.portfolioImagePath,
  });

  @override
  List<Object?> get props => [
    idDocumentPath,
    certificationPath,
    portfolioImagePath,
  ];
}

class VerificationSubmitted extends VerificationEvent {
  const VerificationSubmitted();
}

class VerificationStatusChecked extends VerificationEvent {
  const VerificationStatusChecked();
}

class VerificationResubmitted extends VerificationEvent {
  final String idDocumentPath;
  final String? certificationPath;

  const VerificationResubmitted({
    required this.idDocumentPath,
    this.certificationPath,
  });

  @override
  List<Object?> get props => [idDocumentPath, certificationPath];
}
