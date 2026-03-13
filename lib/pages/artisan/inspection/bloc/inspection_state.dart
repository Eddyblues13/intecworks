import 'package:equatable/equatable.dart';

enum InspectionStatus { initial, submitting, submitted, error }

class InspectionState extends Equatable {
  final InspectionStatus status;
  final String findings;
  final int estimatedDays;
  final List<String> images;
  final String? errorMessage;

  const InspectionState({
    this.status = InspectionStatus.initial,
    this.findings = '',
    this.estimatedDays = 1,
    this.images = const [],
    this.errorMessage,
  });

  InspectionState copyWith({
    InspectionStatus? status,
    String? findings,
    int? estimatedDays,
    List<String>? images,
    String? errorMessage,
  }) {
    return InspectionState(
      status: status ?? this.status,
      findings: findings ?? this.findings,
      estimatedDays: estimatedDays ?? this.estimatedDays,
      images: images ?? this.images,
      errorMessage: errorMessage,
    );
  }

  bool get isValid => findings.trim().isNotEmpty && estimatedDays > 0;

  @override
  List<Object?> get props => [
    status,
    findings,
    estimatedDays,
    images,
    errorMessage,
  ];
}
