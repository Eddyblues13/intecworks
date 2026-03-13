import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum MaterialRequestFormStatus { initial, submitting, submitted, error }

class MaterialRequestFormState extends Equatable {
  final MaterialRequestFormStatus status;
  final List<MaterialRequestItem> items;
  final String? errorMessage;

  const MaterialRequestFormState({
    this.status = MaterialRequestFormStatus.initial,
    this.items = const [],
    this.errorMessage,
  });

  bool get isValid => items.isNotEmpty;

  MaterialRequestFormState copyWith({
    MaterialRequestFormStatus? status,
    List<MaterialRequestItem>? items,
    String? errorMessage,
  }) {
    return MaterialRequestFormState(
      status: status ?? this.status,
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, errorMessage];
}
