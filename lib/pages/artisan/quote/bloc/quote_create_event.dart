import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

abstract class QuoteCreateEvent extends Equatable {
  const QuoteCreateEvent();
  @override
  List<Object?> get props => [];
}

class QuoteItemAdded extends QuoteCreateEvent {
  final QuoteItem item;
  const QuoteItemAdded(this.item);
  @override
  List<Object?> get props => [item];
}

class QuoteItemRemoved extends QuoteCreateEvent {
  final int index;
  const QuoteItemRemoved(this.index);
  @override
  List<Object?> get props => [index];
}

class QuoteTimelineChanged extends QuoteCreateEvent {
  final String timeline;
  const QuoteTimelineChanged(this.timeline);
  @override
  List<Object?> get props => [timeline];
}

class QuoteNotesChanged extends QuoteCreateEvent {
  final String notes;
  const QuoteNotesChanged(this.notes);
  @override
  List<Object?> get props => [notes];
}

class QuoteCreateSubmitted extends QuoteCreateEvent {
  final String jobId;
  const QuoteCreateSubmitted(this.jobId);
  @override
  List<Object?> get props => [jobId];
}
