import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

abstract class ScopeEvent extends Equatable {
  const ScopeEvent();
  @override
  List<Object?> get props => [];
}

class ScopeClassificationSelected extends ScopeEvent {
  final ScopeClassification classification;
  const ScopeClassificationSelected(this.classification);
  @override
  List<Object?> get props => [classification];
}

class ScopeSubmitted extends ScopeEvent {
  final String jobId;
  const ScopeSubmitted(this.jobId);
  @override
  List<Object?> get props => [jobId];
}
