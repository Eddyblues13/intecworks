import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum BrowseArtisansStatus { initial, loading, loaded, error }

class BrowseArtisansState extends Equatable {
  final BrowseArtisansStatus status;
  final List<PublicArtisan> artisans;
  final String? categoryId;
  final double? minRating;
  final double? maxDistance;
  final double? maxPrice;
  final bool availableOnly;
  final String? errorMessage;

  const BrowseArtisansState({
    this.status = BrowseArtisansStatus.initial,
    this.artisans = const [],
    this.categoryId,
    this.minRating,
    this.maxDistance,
    this.maxPrice,
    this.availableOnly = false,
    this.errorMessage,
  });

  BrowseArtisansState copyWith({
    BrowseArtisansStatus? status,
    List<PublicArtisan>? artisans,
    String? categoryId,
    double? minRating,
    double? maxDistance,
    double? maxPrice,
    bool? availableOnly,
    String? errorMessage,
  }) {
    return BrowseArtisansState(
      status: status ?? this.status,
      artisans: artisans ?? this.artisans,
      categoryId: categoryId ?? this.categoryId,
      minRating: minRating ?? this.minRating,
      maxDistance: maxDistance ?? this.maxDistance,
      maxPrice: maxPrice ?? this.maxPrice,
      availableOnly: availableOnly ?? this.availableOnly,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    artisans,
    categoryId,
    minRating,
    maxDistance,
    maxPrice,
    availableOnly,
    errorMessage,
  ];
}
