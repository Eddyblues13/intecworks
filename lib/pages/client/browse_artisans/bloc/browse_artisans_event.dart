import 'package:equatable/equatable.dart';

abstract class BrowseArtisansEvent extends Equatable {
  const BrowseArtisansEvent();
  @override
  List<Object?> get props => [];
}

class BrowseArtisansLoaded extends BrowseArtisansEvent {
  final String? categoryId;
  const BrowseArtisansLoaded({this.categoryId});
  @override
  List<Object?> get props => [categoryId];
}

class BrowseArtisansFilterUpdated extends BrowseArtisansEvent {
  final double? minRating;
  final double? maxDistance;
  final double? maxPrice;
  final bool? availableOnly;
  const BrowseArtisansFilterUpdated({
    this.minRating,
    this.maxDistance,
    this.maxPrice,
    this.availableOnly,
  });
  @override
  List<Object?> get props => [minRating, maxDistance, maxPrice, availableOnly];
}

class BrowseArtisansRefreshed extends BrowseArtisansEvent {
  const BrowseArtisansRefreshed();
}
