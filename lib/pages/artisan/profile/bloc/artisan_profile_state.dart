import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ArtisanProfileStatus { initial, loading, loaded, error }

class ArtisanProfileState extends Equatable {
  final ArtisanProfileStatus status;
  final ArtisanProfile? profile;
  final String? errorMessage;

  const ArtisanProfileState({
    this.status = ArtisanProfileStatus.initial,
    this.profile,
    this.errorMessage,
  });

  ArtisanProfileState copyWith({
    ArtisanProfileStatus? status,
    ArtisanProfile? profile,
    String? errorMessage,
  }) {
    return ArtisanProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, profile, errorMessage];
}
