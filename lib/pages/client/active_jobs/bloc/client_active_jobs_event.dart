import 'package:equatable/equatable.dart';

abstract class ClientActiveJobsEvent extends Equatable {
  const ClientActiveJobsEvent();
  @override
  List<Object?> get props => [];
}

class ClientActiveJobsLoaded extends ClientActiveJobsEvent {}

class ClientActiveJobsRefreshed extends ClientActiveJobsEvent {}
