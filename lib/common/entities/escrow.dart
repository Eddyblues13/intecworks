import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

class Escrow extends Equatable {
  final String id;
  final String jobId;
  final String clientId;
  final EscrowStatus status;
  final double depositAmount;
  final double remainingAmount;
  final double materialAmount;
  final double totalFunded;
  final double totalReleased;
  final double totalRefunded;
  final DateTime? createdAt;
  final DateTime? fullyFundedAt;
  final DateTime? releasedAt;

  const Escrow({
    required this.id,
    required this.jobId,
    required this.clientId,
    this.status = EscrowStatus.notStarted,
    this.depositAmount = 0.0,
    this.remainingAmount = 0.0,
    this.materialAmount = 0.0,
    this.totalFunded = 0.0,
    this.totalReleased = 0.0,
    this.totalRefunded = 0.0,
    this.createdAt,
    this.fullyFundedAt,
    this.releasedAt,
  });

  Escrow copyWith({
    String? id,
    String? jobId,
    String? clientId,
    EscrowStatus? status,
    double? depositAmount,
    double? remainingAmount,
    double? materialAmount,
    double? totalFunded,
    double? totalReleased,
    double? totalRefunded,
    DateTime? createdAt,
    DateTime? fullyFundedAt,
    DateTime? releasedAt,
  }) {
    return Escrow(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      clientId: clientId ?? this.clientId,
      status: status ?? this.status,
      depositAmount: depositAmount ?? this.depositAmount,
      remainingAmount: remainingAmount ?? this.remainingAmount,
      materialAmount: materialAmount ?? this.materialAmount,
      totalFunded: totalFunded ?? this.totalFunded,
      totalReleased: totalReleased ?? this.totalReleased,
      totalRefunded: totalRefunded ?? this.totalRefunded,
      createdAt: createdAt ?? this.createdAt,
      fullyFundedAt: fullyFundedAt ?? this.fullyFundedAt,
      releasedAt: releasedAt ?? this.releasedAt,
    );
  }

  factory Escrow.fromJson(Map<String, dynamic> json) {
    return Escrow(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      clientId: json['clientId'] ?? '',
      status: EscrowStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => EscrowStatus.notStarted,
      ),
      depositAmount: (json['depositAmount'] as num?)?.toDouble() ?? 0.0,
      remainingAmount: (json['remainingAmount'] as num?)?.toDouble() ?? 0.0,
      materialAmount: (json['materialAmount'] as num?)?.toDouble() ?? 0.0,
      totalFunded: (json['totalFunded'] as num?)?.toDouble() ?? 0.0,
      totalReleased: (json['totalReleased'] as num?)?.toDouble() ?? 0.0,
      totalRefunded: (json['totalRefunded'] as num?)?.toDouble() ?? 0.0,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
      fullyFundedAt: json['fullyFundedAt'] != null
          ? DateTime.tryParse(json['fullyFundedAt'])
          : null,
      releasedAt: json['releasedAt'] != null
          ? DateTime.tryParse(json['releasedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'clientId': clientId,
    'status': status.name,
    'depositAmount': depositAmount,
    'remainingAmount': remainingAmount,
    'materialAmount': materialAmount,
    'totalFunded': totalFunded,
    'totalReleased': totalReleased,
    'totalRefunded': totalRefunded,
    'createdAt': createdAt?.toIso8601String(),
    'fullyFundedAt': fullyFundedAt?.toIso8601String(),
    'releasedAt': releasedAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    jobId,
    clientId,
    status,
    depositAmount,
    remainingAmount,
    materialAmount,
    totalFunded,
    totalReleased,
    totalRefunded,
    createdAt,
    fullyFundedAt,
    releasedAt,
  ];
}
