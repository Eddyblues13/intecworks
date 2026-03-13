import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

class Quote extends Equatable {
  final String id;
  final String jobId;
  final String artisanId;
  final QuoteStatus status;
  final double totalAmount;
  final double laborTotal;
  final double materialTotal;
  final String? timeline;
  final String? notes;
  final List<QuoteItem> items;
  final DateTime? submittedAt;
  final DateTime? adminReviewedAt;
  final DateTime? clientRespondedAt;
  final DateTime? expiresAt;

  const Quote({
    required this.id,
    required this.jobId,
    required this.artisanId,
    this.status = QuoteStatus.draft,
    this.totalAmount = 0.0,
    this.laborTotal = 0.0,
    this.materialTotal = 0.0,
    this.timeline,
    this.notes,
    this.items = const [],
    this.submittedAt,
    this.adminReviewedAt,
    this.clientRespondedAt,
    this.expiresAt,
  });

  Quote copyWith({
    String? id,
    String? jobId,
    String? artisanId,
    QuoteStatus? status,
    double? totalAmount,
    double? laborTotal,
    double? materialTotal,
    String? timeline,
    String? notes,
    List<QuoteItem>? items,
    DateTime? submittedAt,
    DateTime? adminReviewedAt,
    DateTime? clientRespondedAt,
    DateTime? expiresAt,
  }) {
    return Quote(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      artisanId: artisanId ?? this.artisanId,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      laborTotal: laborTotal ?? this.laborTotal,
      materialTotal: materialTotal ?? this.materialTotal,
      timeline: timeline ?? this.timeline,
      notes: notes ?? this.notes,
      items: items ?? this.items,
      submittedAt: submittedAt ?? this.submittedAt,
      adminReviewedAt: adminReviewedAt ?? this.adminReviewedAt,
      clientRespondedAt: clientRespondedAt ?? this.clientRespondedAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      artisanId: json['artisanId'] ?? '',
      status: QuoteStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => QuoteStatus.draft,
      ),
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      laborTotal: (json['laborTotal'] as num?)?.toDouble() ?? 0.0,
      materialTotal: (json['materialTotal'] as num?)?.toDouble() ?? 0.0,
      timeline: json['timeline'],
      notes: json['notes'],
      items:
          (json['items'] as List?)
              ?.map((e) => QuoteItem.fromJson(e))
              .toList() ??
          [],
      submittedAt: json['submittedAt'] != null
          ? DateTime.tryParse(json['submittedAt'])
          : null,
      adminReviewedAt: json['adminReviewedAt'] != null
          ? DateTime.tryParse(json['adminReviewedAt'])
          : null,
      clientRespondedAt: json['clientRespondedAt'] != null
          ? DateTime.tryParse(json['clientRespondedAt'])
          : null,
      expiresAt: json['expiresAt'] != null
          ? DateTime.tryParse(json['expiresAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jobId': jobId,
      'artisanId': artisanId,
      'status': status.name,
      'totalAmount': totalAmount,
      'laborTotal': laborTotal,
      'materialTotal': materialTotal,
      'timeline': timeline,
      'notes': notes,
      'items': items.map((e) => e.toJson()).toList(),
      'submittedAt': submittedAt?.toIso8601String(),
      'adminReviewedAt': adminReviewedAt?.toIso8601String(),
      'clientRespondedAt': clientRespondedAt?.toIso8601String(),
      'expiresAt': expiresAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    jobId,
    artisanId,
    status,
    totalAmount,
    laborTotal,
    materialTotal,
    timeline,
    notes,
    items,
    submittedAt,
    adminReviewedAt,
    clientRespondedAt,
    expiresAt,
  ];
}

enum QuoteItemType { labor, material }

class QuoteItem extends Equatable {
  final String id;
  final String quoteId;
  final QuoteItemType type;
  final String description;
  final int quantity;
  final double unitPrice;
  final double totalPrice;

  const QuoteItem({
    required this.id,
    required this.quoteId,
    required this.type,
    required this.description,
    this.quantity = 1,
    this.unitPrice = 0.0,
    this.totalPrice = 0.0,
  });

  factory QuoteItem.fromJson(Map<String, dynamic> json) {
    return QuoteItem(
      id: json['id'] ?? '',
      quoteId: json['quoteId'] ?? '',
      type: QuoteItemType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => QuoteItemType.labor,
      ),
      description: json['description'] ?? '',
      quantity: json['quantity'] ?? 1,
      unitPrice: (json['unitPrice'] as num?)?.toDouble() ?? 0.0,
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'quoteId': quoteId,
    'type': type.name,
    'description': description,
    'quantity': quantity,
    'unitPrice': unitPrice,
    'totalPrice': totalPrice,
  };

  @override
  List<Object?> get props => [
    id,
    quoteId,
    type,
    description,
    quantity,
    unitPrice,
    totalPrice,
  ];
}
