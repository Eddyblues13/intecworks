import 'package:equatable/equatable.dart';

enum CompletionStatus { initial, submitting, submitted, error }

class CompletionState extends Equatable {
  final CompletionStatus status;
  final List<String> beforeImages;
  final List<String> afterImages;
  final String notes;
  final String? errorMessage;

  const CompletionState({
    this.status = CompletionStatus.initial,
    this.beforeImages = const [],
    this.afterImages = const [],
    this.notes = '',
    this.errorMessage,
  });

  bool get isValid => beforeImages.isNotEmpty && afterImages.isNotEmpty;

  CompletionState copyWith({
    CompletionStatus? status,
    List<String>? beforeImages,
    List<String>? afterImages,
    String? notes,
    String? errorMessage,
  }) {
    return CompletionState(
      status: status ?? this.status,
      beforeImages: beforeImages ?? this.beforeImages,
      afterImages: afterImages ?? this.afterImages,
      notes: notes ?? this.notes,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    beforeImages,
    afterImages,
    notes,
    errorMessage,
  ];
}
