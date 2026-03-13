import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

// ═══════════════════════════════════════════════════════
//  SUPPLIER QUOTE
// ═══════════════════════════════════════════════════════

class SupplierQuote extends Equatable {
  final String id;
  final String materialRequestId;
  final String supplierId;
  final String supplierName;
  final List<SupplierQuoteItem> items;
  final double totalAmount;
  final double deliveryFee;
  final int estimatedDeliveryDays;
  final String? notes;
  final SupplierQuoteStatus status;
  final DateTime? createdAt;

  const SupplierQuote({
    required this.id,
    required this.materialRequestId,
    required this.supplierId,
    this.supplierName = '',
    this.items = const [],
    this.totalAmount = 0.0,
    this.deliveryFee = 0.0,
    this.estimatedDeliveryDays = 0,
    this.notes,
    this.status = SupplierQuoteStatus.pending,
    this.createdAt,
  });

  double get grandTotal => totalAmount + deliveryFee;

  factory SupplierQuote.fromJson(Map<String, dynamic> json) {
    return SupplierQuote(
      id: (json['id'] ?? '').toString(),
      materialRequestId: (json['material_request_id'] ?? json['materialRequestId'] ?? '').toString(),
      supplierId: (json['supplier_id'] ?? json['supplierId'] ?? '').toString(),
      supplierName: json['supplier_name'] ?? json['supplierName'] ?? '',
      items: (json['items'] as List?)
              ?.whereType<Map<String, dynamic>>()
              .map((e) => SupplierQuoteItem.fromJson(e))
              .toList() ??
          [],
      totalAmount: (json['total_amount'] ?? json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      deliveryFee: (json['delivery_fee'] ?? json['deliveryFee'] as num?)?.toDouble() ?? 0.0,
      estimatedDeliveryDays: json['estimated_delivery_days'] ?? json['estimatedDeliveryDays'] ?? 0,
      notes: json['notes'],
      status: SupplierQuoteStatus.values.firstWhere(
        (e) => e.name == (json['status'] ?? ''),
        orElse: () => SupplierQuoteStatus.pending,
      ),
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt'])
              : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'material_request_id': materialRequestId,
        'supplier_id': supplierId,
        'supplier_name': supplierName,
        'items': items.map((e) => e.toJson()).toList(),
        'total_amount': totalAmount,
        'delivery_fee': deliveryFee,
        'estimated_delivery_days': estimatedDeliveryDays,
        'notes': notes,
        'status': status.name,
        'created_at': createdAt?.toIso8601String(),
      };

  SupplierQuote copyWith({
    String? id,
    String? materialRequestId,
    String? supplierId,
    String? supplierName,
    List<SupplierQuoteItem>? items,
    double? totalAmount,
    double? deliveryFee,
    int? estimatedDeliveryDays,
    String? notes,
    SupplierQuoteStatus? status,
    DateTime? createdAt,
  }) {
    return SupplierQuote(
      id: id ?? this.id,
      materialRequestId: materialRequestId ?? this.materialRequestId,
      supplierId: supplierId ?? this.supplierId,
      supplierName: supplierName ?? this.supplierName,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      estimatedDeliveryDays: estimatedDeliveryDays ?? this.estimatedDeliveryDays,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        materialRequestId,
        supplierId,
        supplierName,
        items,
        totalAmount,
        deliveryFee,
        estimatedDeliveryDays,
        notes,
        status,
        createdAt,
      ];
}

class SupplierQuoteItem extends Equatable {
  final String id;
  final String name;
  final int quantity;
  final String? unit;
  final double unitPrice;
  final double totalPrice;
  final String? specifications;

  const SupplierQuoteItem({
    required this.id,
    required this.name,
    this.quantity = 1,
    this.unit,
    this.unitPrice = 0.0,
    this.totalPrice = 0.0,
    this.specifications,
  });

  factory SupplierQuoteItem.fromJson(Map<String, dynamic> json) {
    return SupplierQuoteItem(
      id: (json['id'] ?? '').toString(),
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? 1,
      unit: json['unit'],
      unitPrice: (json['unit_price'] ?? json['unitPrice'] as num?)?.toDouble() ?? 0.0,
      totalPrice: (json['total_price'] ?? json['totalPrice'] as num?)?.toDouble() ?? 0.0,
      specifications: json['specifications'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'quantity': quantity,
        'unit': unit,
        'unit_price': unitPrice,
        'total_price': totalPrice,
        'specifications': specifications,
      };

  @override
  List<Object?> get props => [id, name, quantity, unit, unitPrice, totalPrice, specifications];
}

// ═══════════════════════════════════════════════════════
//  PRODUCT (SUPPLIER CATALOG)
// ═══════════════════════════════════════════════════════

class Product extends Equatable {
  final String id;
  final String supplierId;
  final String name;
  final String? description;
  final String? category;
  final double price;
  final String? unit;
  final int stockQuantity;
  final int lowStockThreshold;
  final List<String> images;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Product({
    required this.id,
    required this.supplierId,
    required this.name,
    this.description,
    this.category,
    this.price = 0.0,
    this.unit,
    this.stockQuantity = 0,
    this.lowStockThreshold = 5,
    this.images = const [],
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  bool get isLowStock => stockQuantity <= lowStockThreshold && stockQuantity > 0;
  bool get isOutOfStock => stockQuantity <= 0;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] ?? '').toString(),
      supplierId: (json['supplier_id'] ?? json['supplierId'] ?? '').toString(),
      name: json['name'] ?? '',
      description: json['description'],
      category: json['category'],
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      unit: json['unit'],
      stockQuantity: json['stock_quantity'] ?? json['stockQuantity'] ?? 0,
      lowStockThreshold: json['low_stock_threshold'] ?? json['lowStockThreshold'] ?? 5,
      images: List<String>.from(json['images'] ?? []),
      isActive: json['is_active'] ?? json['isActive'] ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt'])
              : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'])
          : json['updatedAt'] != null
              ? DateTime.tryParse(json['updatedAt'])
              : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'supplier_id': supplierId,
        'name': name,
        'description': description,
        'category': category,
        'price': price,
        'unit': unit,
        'stock_quantity': stockQuantity,
        'low_stock_threshold': lowStockThreshold,
        'images': images,
        'is_active': isActive,
      };

  Product copyWith({
    String? id,
    String? supplierId,
    String? name,
    String? description,
    String? category,
    double? price,
    String? unit,
    int? stockQuantity,
    int? lowStockThreshold,
    List<String>? images,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id ?? this.id,
      supplierId: supplierId ?? this.supplierId,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      price: price ?? this.price,
      unit: unit ?? this.unit,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      images: images ?? this.images,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        supplierId,
        name,
        description,
        category,
        price,
        unit,
        stockQuantity,
        lowStockThreshold,
        images,
        isActive,
        createdAt,
        updatedAt,
      ];
}
