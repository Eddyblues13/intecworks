// ── Client Home BLoC State ──
import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ClientHomeStatus { initial, loading, loaded, error }

class ClientHomeState extends Equatable {
  final ClientHomeStatus status;
  final List<JobCategory> categories;
  final List<Job> activeJobs;
  final List<Job> completedJobs;
  final List<PublicArtisan> recommendedArtisans;
  final List<PublicArtisan> recentlyHired;
  final int activeJobCount;
  final int pendingJobCount;
  final int completedJobCount;
  final int pendingRequests;
  final String? errorMessage;

  const ClientHomeState({
    this.status = ClientHomeStatus.initial,
    this.categories = const [],
    this.activeJobs = const [],
    this.completedJobs = const [],
    this.recommendedArtisans = const [],
    this.recentlyHired = const [],
    this.activeJobCount = 0,
    this.pendingJobCount = 0,
    this.completedJobCount = 0,
    this.pendingRequests = 0,
    this.errorMessage,
  });

  ClientHomeState copyWith({
    ClientHomeStatus? status,
    List<JobCategory>? categories,
    List<Job>? activeJobs,
    List<Job>? completedJobs,
    List<PublicArtisan>? recommendedArtisans,
    List<PublicArtisan>? recentlyHired,
    int? activeJobCount,
    int? pendingJobCount,
    int? completedJobCount,
    int? pendingRequests,
    String? errorMessage,
  }) {
    return ClientHomeState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      activeJobs: activeJobs ?? this.activeJobs,
      completedJobs: completedJobs ?? this.completedJobs,
      recommendedArtisans: recommendedArtisans ?? this.recommendedArtisans,
      recentlyHired: recentlyHired ?? this.recentlyHired,
      activeJobCount: activeJobCount ?? this.activeJobCount,
      pendingJobCount: pendingJobCount ?? this.pendingJobCount,
      completedJobCount: completedJobCount ?? this.completedJobCount,
      pendingRequests: pendingRequests ?? this.pendingRequests,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    categories,
    activeJobs,
    completedJobs,
    recommendedArtisans,
    recentlyHired,
    activeJobCount,
    pendingJobCount,
    completedJobCount,
    pendingRequests,
    errorMessage,
  ];
}
