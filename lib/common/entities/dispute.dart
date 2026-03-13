import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

class Dispute extends Equatable {
  final String id;
  final String jobId;
  final String? supplierOrderId;
  final String openedBy;
  final DisputeStatus status;
  final String reason;
  final List<DisputeEvidence> evidence;
  final String? resolution;
  final String? resolutionNotes;
  final DateTime? resolvedAt;
  final String? escrowAction;

  const Dispute({
    required this.id,
    required this.jobId,
    this.supplierOrderId,
    required this.openedBy,
    this.status = DisputeStatus.none,
    required this.reason,
    this.evidence = const [],
    this.resolution,
    this.resolutionNotes,
    this.resolvedAt,
    this.escrowAction,
  });

  factory Dispute.fromJson(Map<String, dynamic> json) {
    return Dispute(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      supplierOrderId: json['supplierOrderId'],
      openedBy: json['openedBy'] ?? '',
      status: DisputeStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => DisputeStatus.none,
      ),
      reason: json['reason'] ?? '',
      evidence:
          (json['evidence'] as List?)
              ?.map((e) => DisputeEvidence.fromJson(e))
              .toList() ??
          [],
      resolution: json['resolution'],
      resolutionNotes: json['resolutionNotes'],
      resolvedAt: json['resolvedAt'] != null
          ? DateTime.tryParse(json['resolvedAt'])
          : null,
      escrowAction: json['escrowAction'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'supplierOrderId': supplierOrderId,
    'openedBy': openedBy,
    'status': status.name,
    'reason': reason,
    'evidence': evidence.map((e) => e.toJson()).toList(),
    'resolution': resolution,
    'resolutionNotes': resolutionNotes,
    'resolvedAt': resolvedAt?.toIso8601String(),
    'escrowAction': escrowAction,
  };

  @override
  List<Object?> get props => [
    id,
    jobId,
    supplierOrderId,
    openedBy,
    status,
    reason,
    evidence,
    resolution,
    resolutionNotes,
    resolvedAt,
    escrowAction,
  ];
}

class DisputeEvidence extends Equatable {
  final String id;
  final String disputeId;
  final String submittedBy;
  final String type; // image, text, chat_log, document
  final String? content;
  final String? url;
  final DateTime? submittedAt;

  const DisputeEvidence({
    required this.id,
    required this.disputeId,
    required this.submittedBy,
    required this.type,
    this.content,
    this.url,
    this.submittedAt,
  });

  factory DisputeEvidence.fromJson(Map<String, dynamic> json) {
    return DisputeEvidence(
      id: json['id'] ?? '',
      disputeId: json['disputeId'] ?? '',
      submittedBy: json['submittedBy'] ?? '',
      type: json['type'] ?? 'text',
      content: json['content'],
      url: json['url'],
      submittedAt: json['submittedAt'] != null
          ? DateTime.tryParse(json['submittedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'disputeId': disputeId,
    'submittedBy': submittedBy,
    'type': type,
    'content': content,
    'url': url,
    'submittedAt': submittedAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    disputeId,
    submittedBy,
    type,
    content,
    url,
    submittedAt,
  ];
}

class Cancellation extends Equatable {
  final String id;
  final String jobId;
  final CancelledBy cancelledBy;
  final DateTime cancelledAt;
  final bool workHadStarted;
  final ArtisanCancellationGround? grounds;
  final String? groundsDescription;
  final CancellationOutcome status;
  final double? adminValuation;
  final Map<String, dynamic>? payoutConsequence;
  final double? trustScoreImpact;

  const Cancellation({
    required this.id,
    required this.jobId,
    required this.cancelledBy,
    required this.cancelledAt,
    this.workHadStarted = false,
    this.grounds,
    this.groundsDescription,
    this.status = CancellationOutcome.cancelledByClientPreWork,
    this.adminValuation,
    this.payoutConsequence,
    this.trustScoreImpact,
  });

  factory Cancellation.fromJson(Map<String, dynamic> json) {
    return Cancellation(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      cancelledBy: CancelledBy.values.firstWhere(
        (e) => e.name == json['cancelledBy'],
        orElse: () => CancelledBy.client,
      ),
      cancelledAt:
          DateTime.tryParse(json['cancelledAt'] ?? '') ?? DateTime.now(),
      workHadStarted: json['workHadStarted'] ?? false,
      grounds: json['grounds'] != null
          ? ArtisanCancellationGround.values.firstWhere(
              (e) => e.name == json['grounds'],
              orElse: () => ArtisanCancellationGround.other,
            )
          : null,
      groundsDescription: json['groundsDescription'],
      status: CancellationOutcome.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => CancellationOutcome.cancelledByClientPreWork,
      ),
      adminValuation: (json['adminValuation'] as num?)?.toDouble(),
      payoutConsequence: json['payoutConsequence'] != null
          ? Map<String, dynamic>.from(json['payoutConsequence'])
          : null,
      trustScoreImpact: (json['trustScoreImpact'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'cancelledBy': cancelledBy.name,
    'cancelledAt': cancelledAt.toIso8601String(),
    'workHadStarted': workHadStarted,
    'grounds': grounds?.name,
    'groundsDescription': groundsDescription,
    'status': status.name,
    'adminValuation': adminValuation,
    'payoutConsequence': payoutConsequence,
    'trustScoreImpact': trustScoreImpact,
  };

  @override
  List<Object?> get props => [
    id,
    jobId,
    cancelledBy,
    cancelledAt,
    workHadStarted,
    grounds,
    groundsDescription,
    status,
    adminValuation,
    payoutConsequence,
    trustScoreImpact,
  ];
}
