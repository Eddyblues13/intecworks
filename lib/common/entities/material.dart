import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

class MaterialRequest extends Equatable {
  final String id;
  final String jobId;
  final String artisanId;
  final List<MaterialRequestItem> items;
  final MaterialRequestStatus status;
  final DateTime? createdAt;

  const MaterialRequest({
    required this.id,
    required this.jobId,
    required this.artisanId,
    this.items = const [],
    this.status = MaterialRequestStatus.pending,
    this.createdAt,
  });

  factory MaterialRequest.fromJson(Map<String, dynamic> json) {
    return MaterialRequest(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      artisanId: json['artisanId'] ?? '',
      items:
          (json['items'] as List?)
              ?.map((e) => MaterialRequestItem.fromJson(e))
              .toList() ??
          [],
      status: MaterialRequestStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => MaterialRequestStatus.pending,
      ),
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'artisanId': artisanId,
    'items': items.map((e) => e.toJson()).toList(),
    'status': status.name,
    'createdAt': createdAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [id, jobId, artisanId, items, status, createdAt];
}

class MaterialRequestItem extends Equatable {
  final String id;
  final String requestId;
  final String name;
  final String? description;
  final int quantity;
  final String? unit;
  final String? specifications;

  const MaterialRequestItem({
    required this.id,
    required this.requestId,
    required this.name,
    this.description,
    this.quantity = 1,
    this.unit,
    this.specifications,
  });

  factory MaterialRequestItem.fromJson(Map<String, dynamic> json) {
    return MaterialRequestItem(
      id: json['id'] ?? '',
      requestId: json['requestId'] ?? '',
      name: json['name'] ?? '',
      description: json['description'],
      quantity: json['quantity'] ?? 1,
      unit: json['unit'],
      specifications: json['specifications'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'requestId': requestId,
    'name': name,
    'description': description,
    'quantity': quantity,
    'unit': unit,
    'specifications': specifications,
  };

  @override
  List<Object?> get props => [
    id,
    requestId,
    name,
    description,
    quantity,
    unit,
    specifications,
  ];
}

class SupplierOrder extends Equatable {
  final String id;
  final String materialRequestId;
  final String supplierQuoteId;
  final String supplierId;
  final String clientId;
  final String jobId;
  final SupplierOrderStatus status;
  final double fundedAmount;
  final String? deliveryAddress;
  final DateTime? createdAt;

  const SupplierOrder({
    required this.id,
    required this.materialRequestId,
    required this.supplierQuoteId,
    required this.supplierId,
    required this.clientId,
    required this.jobId,
    this.status = SupplierOrderStatus.requestReceived,
    this.fundedAmount = 0.0,
    this.deliveryAddress,
    this.createdAt,
  });

  factory SupplierOrder.fromJson(Map<String, dynamic> json) {
    return SupplierOrder(
      id: json['id'] ?? '',
      materialRequestId: json['materialRequestId'] ?? '',
      supplierQuoteId: json['supplierQuoteId'] ?? '',
      supplierId: json['supplierId'] ?? '',
      clientId: json['clientId'] ?? '',
      jobId: json['jobId'] ?? '',
      status: SupplierOrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => SupplierOrderStatus.requestReceived,
      ),
      fundedAmount: (json['fundedAmount'] as num?)?.toDouble() ?? 0.0,
      deliveryAddress: json['deliveryAddress'],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'materialRequestId': materialRequestId,
    'supplierQuoteId': supplierQuoteId,
    'supplierId': supplierId,
    'clientId': clientId,
    'jobId': jobId,
    'status': status.name,
    'fundedAmount': fundedAmount,
    'deliveryAddress': deliveryAddress,
    'createdAt': createdAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    materialRequestId,
    supplierQuoteId,
    supplierId,
    clientId,
    jobId,
    status,
    fundedAmount,
    deliveryAddress,
    createdAt,
  ];
}

class DeliveryProof extends Equatable {
  final String id;
  final String supplierOrderId;
  final List<String> images;
  final String? notes;
  final DateTime? uploadedAt;
  final bool confirmedByArtisan;
  final bool confirmedByClient;
  final DateTime? confirmedAt;

  const DeliveryProof({
    required this.id,
    required this.supplierOrderId,
    this.images = const [],
    this.notes,
    this.uploadedAt,
    this.confirmedByArtisan = false,
    this.confirmedByClient = false,
    this.confirmedAt,
  });

  factory DeliveryProof.fromJson(Map<String, dynamic> json) {
    return DeliveryProof(
      id: json['id'] ?? '',
      supplierOrderId: json['supplierOrderId'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      notes: json['notes'],
      uploadedAt: json['uploadedAt'] != null
          ? DateTime.tryParse(json['uploadedAt'])
          : null,
      confirmedByArtisan: json['confirmedByArtisan'] ?? false,
      confirmedByClient: json['confirmedByClient'] ?? false,
      confirmedAt: json['confirmedAt'] != null
          ? DateTime.tryParse(json['confirmedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'supplierOrderId': supplierOrderId,
    'images': images,
    'notes': notes,
    'uploadedAt': uploadedAt?.toIso8601String(),
    'confirmedByArtisan': confirmedByArtisan,
    'confirmedByClient': confirmedByClient,
    'confirmedAt': confirmedAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    supplierOrderId,
    images,
    notes,
    uploadedAt,
    confirmedByArtisan,
    confirmedByClient,
    confirmedAt,
  ];
}
