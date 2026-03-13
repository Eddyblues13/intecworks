import 'package:equatable/equatable.dart';

abstract class ArtisanProfileEvent extends Equatable {
  const ArtisanProfileEvent();
  @override
  List<Object?> get props => [];
}

class ArtisanProfileLoaded extends ArtisanProfileEvent {
  const ArtisanProfileLoaded();
}

class ArtisanProfileRefreshed extends ArtisanProfileEvent {
  const ArtisanProfileRefreshed();
}
