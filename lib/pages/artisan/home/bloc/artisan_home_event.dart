// ── Artisan Home BLoC Events ──
import 'package:equatable/equatable.dart';

abstract class ArtisanHomeEvent extends Equatable {
  const ArtisanHomeEvent();

  @override
  List<Object?> get props => [];
}

class ArtisanHomeLoaded extends ArtisanHomeEvent {
  const ArtisanHomeLoaded();
}

class ArtisanHomeRefreshed extends ArtisanHomeEvent {
  const ArtisanHomeRefreshed();
}

class ArtisanJobMatchReceived extends ArtisanHomeEvent {
  final String jobId;
  const ArtisanJobMatchReceived(this.jobId);

  @override
  List<Object?> get props => [jobId];
}

class ArtisanJobMatchResponded extends ArtisanHomeEvent {
  final String jobId;
  final bool accepted;

  const ArtisanJobMatchResponded({required this.jobId, required this.accepted});

  @override
  List<Object?> get props => [jobId, accepted];
}
