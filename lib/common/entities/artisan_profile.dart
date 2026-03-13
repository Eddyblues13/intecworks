import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

class ArtisanProfile extends Equatable {
  final String id;
  final String userId;
  final String? govIdUrl;
  final List<String> skillProofUrls;
  final VerificationStatus verificationStatus;
  final String? verificationNotes;
  final List<String> skillCategories;
  final double serviceRadius;
  final double trustScore;
  final String? skillBadge;
  final TrustTier tier;
  final int currentActiveJobs;
  final int currentScheduledJobs;
  final bool isAvailable;
  final DateTime? approvedAt;

  const ArtisanProfile({
    required this.id,
    required this.userId,
    this.govIdUrl,
    this.skillProofUrls = const [],
    this.verificationStatus = VerificationStatus.draft,
    this.verificationNotes,
    this.skillCategories = const [],
    this.serviceRadius = 15.0,
    this.trustScore = 0.0,
    this.skillBadge,
    this.tier = TrustTier.bronze,
    this.currentActiveJobs = 0,
    this.currentScheduledJobs = 0,
    this.isAvailable = true,
    this.approvedAt,
  });

  bool get canAcceptJob =>
      (currentActiveJobs + currentScheduledJobs) < 3 &&
      currentActiveJobs < 2 &&
      currentScheduledJobs < 1;

  int get remainingSlots => 3 - (currentActiveJobs + currentScheduledJobs);

  ArtisanProfile copyWith({
    String? id,
    String? userId,
    String? govIdUrl,
    List<String>? skillProofUrls,
    VerificationStatus? verificationStatus,
    String? verificationNotes,
    List<String>? skillCategories,
    double? serviceRadius,
    double? trustScore,
    String? skillBadge,
    TrustTier? tier,
    int? currentActiveJobs,
    int? currentScheduledJobs,
    bool? isAvailable,
    DateTime? approvedAt,
  }) {
    return ArtisanProfile(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      govIdUrl: govIdUrl ?? this.govIdUrl,
      skillProofUrls: skillProofUrls ?? this.skillProofUrls,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verificationNotes: verificationNotes ?? this.verificationNotes,
      skillCategories: skillCategories ?? this.skillCategories,
      serviceRadius: serviceRadius ?? this.serviceRadius,
      trustScore: trustScore ?? this.trustScore,
      skillBadge: skillBadge ?? this.skillBadge,
      tier: tier ?? this.tier,
      currentActiveJobs: currentActiveJobs ?? this.currentActiveJobs,
      currentScheduledJobs: currentScheduledJobs ?? this.currentScheduledJobs,
      isAvailable: isAvailable ?? this.isAvailable,
      approvedAt: approvedAt ?? this.approvedAt,
    );
  }

  factory ArtisanProfile.fromJson(Map<String, dynamic> json) {
    return ArtisanProfile(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      govIdUrl: json['govIdUrl'],
      skillProofUrls: List<String>.from(json['skillProofUrls'] ?? []),
      verificationStatus: VerificationStatus.values.firstWhere(
        (e) => e.name == json['verificationStatus'],
        orElse: () => VerificationStatus.draft,
      ),
      verificationNotes: json['verificationNotes'],
      skillCategories: List<String>.from(json['skillCategories'] ?? []),
      serviceRadius: (json['serviceRadius'] as num?)?.toDouble() ?? 15.0,
      trustScore: (json['trustScore'] as num?)?.toDouble() ?? 0.0,
      skillBadge: json['skillBadge'],
      tier: TrustTier.values.firstWhere(
        (e) => e.name == json['tier'],
        orElse: () => TrustTier.bronze,
      ),
      currentActiveJobs: json['currentActiveJobs'] ?? 0,
      currentScheduledJobs: json['currentScheduledJobs'] ?? 0,
      isAvailable: json['isAvailable'] ?? true,
      approvedAt: json['approvedAt'] != null
          ? DateTime.tryParse(json['approvedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'govIdUrl': govIdUrl,
      'skillProofUrls': skillProofUrls,
      'verificationStatus': verificationStatus.name,
      'verificationNotes': verificationNotes,
      'skillCategories': skillCategories,
      'serviceRadius': serviceRadius,
      'trustScore': trustScore,
      'skillBadge': skillBadge,
      'tier': tier.name,
      'currentActiveJobs': currentActiveJobs,
      'currentScheduledJobs': currentScheduledJobs,
      'isAvailable': isAvailable,
      'approvedAt': approvedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    govIdUrl,
    skillProofUrls,
    verificationStatus,
    verificationNotes,
    skillCategories,
    serviceRadius,
    trustScore,
    skillBadge,
    tier,
    currentActiveJobs,
    currentScheduledJobs,
    isAvailable,
    approvedAt,
  ];
}
