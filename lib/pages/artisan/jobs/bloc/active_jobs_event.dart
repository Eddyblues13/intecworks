import 'package:equatable/equatable.dart';

abstract class ActiveJobsEvent extends Equatable {
  const ActiveJobsEvent();
  @override
  List<Object?> get props => [];
}

class ActiveJobsLoaded extends ActiveJobsEvent {
  const ActiveJobsLoaded();
}

class ActiveJobsRefreshed extends ActiveJobsEvent {
  const ActiveJobsRefreshed();
}
