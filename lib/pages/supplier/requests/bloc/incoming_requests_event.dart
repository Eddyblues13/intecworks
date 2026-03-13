import 'package:equatable/equatable.dart';

abstract class IncomingRequestsEvent extends Equatable {
  const IncomingRequestsEvent();
  @override
  List<Object?> get props => [];
}

class IncomingRequestsLoaded extends IncomingRequestsEvent {
  const IncomingRequestsLoaded();
}

class IncomingRequestsRefreshed extends IncomingRequestsEvent {
  const IncomingRequestsRefreshed();
}
