import 'package:equatable/equatable.dart';

/// A payment record for a client transaction.
class PaymentRecord extends Equatable {
  final String id;
  final String jobId;
  final double amount;
  final String status; // pending, completed, failed, refunded
  final String method; // card, eft, wallet
  final String? reference;
  final DateTime createdAt;

  const PaymentRecord({
    required this.id,
    required this.jobId,
    required this.amount,
    required this.status,
    required this.method,
    this.reference,
    required this.createdAt,
  });

  factory PaymentRecord.fromJson(Map<String, dynamic> json) {
    return PaymentRecord(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      status: json['status'] ?? 'pending',
      method: json['method'] ?? 'card',
      reference: json['reference'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'amount': amount,
    'status': status,
    'method': method,
    'reference': reference,
    'createdAt': createdAt.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    jobId,
    amount,
    status,
    method,
    reference,
    createdAt,
  ];
}

/// Public-facing artisan card shown to clients when browsing.
class PublicArtisan extends Equatable {
  final String id;
  final String fullName;
  final String? avatarUrl;
  final double rating;
  final int completedJobs;
  final List<String> skillCategories;
  final double? distance;
  final double? hourlyRate;
  final bool isAvailable;
  final String? bio;

  const PublicArtisan({
    required this.id,
    required this.fullName,
    this.avatarUrl,
    this.rating = 0,
    this.completedJobs = 0,
    this.skillCategories = const [],
    this.distance,
    this.hourlyRate,
    this.isAvailable = true,
    this.bio,
  });

  factory PublicArtisan.fromJson(Map<String, dynamic> json) {
    return PublicArtisan(
      id: json['id'] ?? '',
      fullName: json['fullName'] ?? '',
      avatarUrl: json['avatarUrl'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      completedJobs: json['completedJobs'] ?? 0,
      skillCategories: List<String>.from(json['skillCategories'] ?? []),
      distance: (json['distance'] as num?)?.toDouble(),
      hourlyRate: (json['hourlyRate'] as num?)?.toDouble(),
      isAvailable: json['isAvailable'] ?? true,
      bio: json['bio'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullName': fullName,
    'avatarUrl': avatarUrl,
    'rating': rating,
    'completedJobs': completedJobs,
    'skillCategories': skillCategories,
    'distance': distance,
    'hourlyRate': hourlyRate,
    'isAvailable': isAvailable,
    'bio': bio,
  };

  @override
  List<Object?> get props => [
    id,
    fullName,
    avatarUrl,
    rating,
    completedJobs,
    skillCategories,
    distance,
    hourlyRate,
    isAvailable,
    bio,
  ];
}
