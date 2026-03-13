import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

abstract class MaterialRequestEvent extends Equatable {
  const MaterialRequestEvent();
  @override
  List<Object?> get props => [];
}

class MaterialItemAdded extends MaterialRequestEvent {
  final MaterialRequestItem item;
  const MaterialItemAdded(this.item);
  @override
  List<Object?> get props => [item];
}

class MaterialItemRemoved extends MaterialRequestEvent {
  final int index;
  const MaterialItemRemoved(this.index);
  @override
  List<Object?> get props => [index];
}

class MaterialRequestSubmitted extends MaterialRequestEvent {
  final String jobId;
  const MaterialRequestSubmitted(this.jobId);
  @override
  List<Object?> get props => [jobId];
}
