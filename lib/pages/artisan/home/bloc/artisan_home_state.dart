// ── Artisan Home BLoC State ──
import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ArtisanHomeStatus { initial, loading, loaded, error }

class ArtisanHomeState extends Equatable {
  final ArtisanHomeStatus status;
  final List<Job> pendingMatches;
  final List<Job> activeJobs;
  final ArtisanProfile? profile;
  final String? errorMessage;
  final int activeJobCount;
  final int completedJobCount;
  final double walletBalance;

  const ArtisanHomeState({
    this.status = ArtisanHomeStatus.initial,
    this.pendingMatches = const [],
    this.activeJobs = const [],
    this.profile,
    this.errorMessage,
    this.activeJobCount = 0,
    this.completedJobCount = 0,
    this.walletBalance = 0.0,
  });

  ArtisanHomeState copyWith({
    ArtisanHomeStatus? status,
    List<Job>? pendingMatches,
    List<Job>? activeJobs,
    ArtisanProfile? profile,
    String? errorMessage,
    int? activeJobCount,
    int? completedJobCount,
    double? walletBalance,
  }) {
    return ArtisanHomeState(
      status: status ?? this.status,
      pendingMatches: pendingMatches ?? this.pendingMatches,
      activeJobs: activeJobs ?? this.activeJobs,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
      activeJobCount: activeJobCount ?? this.activeJobCount,
      completedJobCount: completedJobCount ?? this.completedJobCount,
      walletBalance: walletBalance ?? this.walletBalance,
    );
  }

  @override
  List<Object?> get props => [
    status,
    pendingMatches,
    activeJobs,
    profile,
    errorMessage,
    activeJobCount,
    completedJobCount,
    walletBalance,
  ];
}
