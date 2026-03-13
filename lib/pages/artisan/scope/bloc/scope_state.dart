import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

enum ScopeStatus { initial, submitting, submitted, error }

class ScopeState extends Equatable {
  final ScopeStatus status;
  final ScopeClassification? classification;
  final String? errorMessage;

  const ScopeState({
    this.status = ScopeStatus.initial,
    this.classification,
    this.errorMessage,
  });

  ScopeState copyWith({
    ScopeStatus? status,
    ScopeClassification? classification,
    String? errorMessage,
  }) {
    return ScopeState(
      status: status ?? this.status,
      classification: classification ?? this.classification,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, classification, errorMessage];
}
