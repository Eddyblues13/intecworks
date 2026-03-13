import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

class SupplierProfile extends Equatable {
  final String id;
  final String userId;
  final String? govIdUrl;
  final String? businessRegUrl;
  final VerificationStatus verificationStatus;
  final String? verificationNotes;
  final List<String> productCategories;
  final List<String> deliveryAreas;
  final double complianceScore;
  final double performanceScore;
  final SubscriptionStatus subscriptionStatus;
  final DateTime? subscriptionExpiresAt;
  final DateTime? approvedAt;

  const SupplierProfile({
    required this.id,
    required this.userId,
    this.govIdUrl,
    this.businessRegUrl,
    this.verificationStatus = VerificationStatus.draft,
    this.verificationNotes,
    this.productCategories = const [],
    this.deliveryAreas = const [],
    this.complianceScore = 0.0,
    this.performanceScore = 0.0,
    this.subscriptionStatus = SubscriptionStatus.none,
    this.subscriptionExpiresAt,
    this.approvedAt,
  });

  bool get isSubscriptionActive =>
      subscriptionStatus == SubscriptionStatus.active;

  bool get isSubscriptionExpired =>
      subscriptionStatus == SubscriptionStatus.expired;

  SupplierProfile copyWith({
    String? id,
    String? userId,
    String? govIdUrl,
    String? businessRegUrl,
    VerificationStatus? verificationStatus,
    String? verificationNotes,
    List<String>? productCategories,
    List<String>? deliveryAreas,
    double? complianceScore,
    double? performanceScore,
    SubscriptionStatus? subscriptionStatus,
    DateTime? subscriptionExpiresAt,
    DateTime? approvedAt,
  }) {
    return SupplierProfile(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      govIdUrl: govIdUrl ?? this.govIdUrl,
      businessRegUrl: businessRegUrl ?? this.businessRegUrl,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verificationNotes: verificationNotes ?? this.verificationNotes,
      productCategories: productCategories ?? this.productCategories,
      deliveryAreas: deliveryAreas ?? this.deliveryAreas,
      complianceScore: complianceScore ?? this.complianceScore,
      performanceScore: performanceScore ?? this.performanceScore,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      subscriptionExpiresAt:
          subscriptionExpiresAt ?? this.subscriptionExpiresAt,
      approvedAt: approvedAt ?? this.approvedAt,
    );
  }

  factory SupplierProfile.fromJson(Map<String, dynamic> json) {
    return SupplierProfile(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      govIdUrl: json['govIdUrl'],
      businessRegUrl: json['businessRegUrl'],
      verificationStatus: VerificationStatus.values.firstWhere(
        (e) => e.name == json['verificationStatus'],
        orElse: () => VerificationStatus.draft,
      ),
      verificationNotes: json['verificationNotes'],
      productCategories: List<String>.from(json['productCategories'] ?? []),
      deliveryAreas: List<String>.from(json['deliveryAreas'] ?? []),
      complianceScore: (json['complianceScore'] as num?)?.toDouble() ?? 0.0,
      performanceScore: (json['performanceScore'] as num?)?.toDouble() ?? 0.0,
      subscriptionStatus: SubscriptionStatus.values.firstWhere(
        (e) => e.name == json['subscriptionStatus'],
        orElse: () => SubscriptionStatus.none,
      ),
      subscriptionExpiresAt: json['subscriptionExpiresAt'] != null
          ? DateTime.tryParse(json['subscriptionExpiresAt'])
          : null,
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
      'businessRegUrl': businessRegUrl,
      'verificationStatus': verificationStatus.name,
      'verificationNotes': verificationNotes,
      'productCategories': productCategories,
      'deliveryAreas': deliveryAreas,
      'complianceScore': complianceScore,
      'performanceScore': performanceScore,
      'subscriptionStatus': subscriptionStatus.name,
      'subscriptionExpiresAt': subscriptionExpiresAt?.toIso8601String(),
      'approvedAt': approvedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    govIdUrl,
    businessRegUrl,
    verificationStatus,
    verificationNotes,
    productCategories,
    deliveryAreas,
    complianceScore,
    performanceScore,
    subscriptionStatus,
    subscriptionExpiresAt,
    approvedAt,
  ];
}
