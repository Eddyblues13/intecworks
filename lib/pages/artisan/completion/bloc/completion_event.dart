import 'package:equatable/equatable.dart';

abstract class CompletionEvent extends Equatable {
  const CompletionEvent();
  @override
  List<Object?> get props => [];
}

class CompletionBeforeImageAdded extends CompletionEvent {
  final String url;
  const CompletionBeforeImageAdded(this.url);
  @override
  List<Object?> get props => [url];
}

class CompletionAfterImageAdded extends CompletionEvent {
  final String url;
  const CompletionAfterImageAdded(this.url);
  @override
  List<Object?> get props => [url];
}

class CompletionNotesChanged extends CompletionEvent {
  final String notes;
  const CompletionNotesChanged(this.notes);
  @override
  List<Object?> get props => [notes];
}

class CompletionSubmitted extends CompletionEvent {
  final String jobId;
  const CompletionSubmitted(this.jobId);
  @override
  List<Object?> get props => [jobId];
}
