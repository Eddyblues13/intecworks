import 'package:equatable/equatable.dart';

abstract class CompletedJobsEvent extends Equatable {
  const CompletedJobsEvent();
  @override
  List<Object?> get props => [];
}

class CompletedJobsLoaded extends CompletedJobsEvent {}

class CompletedJobsRefreshed extends CompletedJobsEvent {}
