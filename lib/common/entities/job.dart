import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

class Job extends Equatable {
  final String id;
  final String clientId;
  final String? artisanId;
  final String categoryId;
  final String? subcategoryId;
  final JobType jobType;
  final String description;
  final List<String> images;
  final String location;
  final double? lat;
  final double? lng;
  final JobStatus status;
  final ScopeClassification? scopeClassification;
  final DateTime createdAt;
  final DateTime? acceptedAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final DateTime? closedAt;

  // ── Extended fields from backend ──
  final List<String> beforePhotos;
  final List<String> afterPhotos;
  final String? completionNotes;
  final int progressPercent;
  final String? progressNotes;
  final String? categoryName;
  final String? subcategoryName;
  final String? clientName;
  final DateTime? inspectionSubmittedAt;
  final DateTime? scopeClassifiedAt;
  final DateTime? quoteSubmittedAt;

  const Job({
    required this.id,
    required this.clientId,
    this.artisanId,
    required this.categoryId,
    this.subcategoryId,
    required this.jobType,
    required this.description,
    this.images = const [],
    required this.location,
    this.lat,
    this.lng,
    this.status = JobStatus.created,
    this.scopeClassification,
    required this.createdAt,
    this.acceptedAt,
    this.startedAt,
    this.completedAt,
    this.closedAt,
    this.beforePhotos = const [],
    this.afterPhotos = const [],
    this.completionNotes,
    this.progressPercent = 0,
    this.progressNotes,
    this.categoryName,
    this.subcategoryName,
    this.clientName,
    this.inspectionSubmittedAt,
    this.scopeClassifiedAt,
    this.quoteSubmittedAt,
  });

  Job copyWith({
    String? id,
    String? clientId,
    String? artisanId,
    String? categoryId,
    String? subcategoryId,
    JobType? jobType,
    String? description,
    List<String>? images,
    String? location,
    double? lat,
    double? lng,
    JobStatus? status,
    ScopeClassification? scopeClassification,
    DateTime? createdAt,
    DateTime? acceptedAt,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? closedAt,
    List<String>? beforePhotos,
    List<String>? afterPhotos,
    String? completionNotes,
    int? progressPercent,
    String? progressNotes,
    String? categoryName,
    String? subcategoryName,
    String? clientName,
    DateTime? inspectionSubmittedAt,
    DateTime? scopeClassifiedAt,
    DateTime? quoteSubmittedAt,
  }) {
    return Job(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      artisanId: artisanId ?? this.artisanId,
      categoryId: categoryId ?? this.categoryId,
      subcategoryId: subcategoryId ?? this.subcategoryId,
      jobType: jobType ?? this.jobType,
      description: description ?? this.description,
      images: images ?? this.images,
      location: location ?? this.location,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      status: status ?? this.status,
      scopeClassification: scopeClassification ?? this.scopeClassification,
      createdAt: createdAt ?? this.createdAt,
      acceptedAt: acceptedAt ?? this.acceptedAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      closedAt: closedAt ?? this.closedAt,
      beforePhotos: beforePhotos ?? this.beforePhotos,
      afterPhotos: afterPhotos ?? this.afterPhotos,
      completionNotes: completionNotes ?? this.completionNotes,
      progressPercent: progressPercent ?? this.progressPercent,
      progressNotes: progressNotes ?? this.progressNotes,
      categoryName: categoryName ?? this.categoryName,
      subcategoryName: subcategoryName ?? this.subcategoryName,
      clientName: clientName ?? this.clientName,
      inspectionSubmittedAt:
          inspectionSubmittedAt ?? this.inspectionSubmittedAt,
      scopeClassifiedAt: scopeClassifiedAt ?? this.scopeClassifiedAt,
      quoteSubmittedAt: quoteSubmittedAt ?? this.quoteSubmittedAt,
    );
  }

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: '${json['id'] ?? ''}',
      clientId: '${json['clientId'] ?? ''}',
      artisanId: json['artisanId']?.toString(),
      categoryId: '${json['categoryId'] ?? ''}',
      subcategoryId: json['subcategoryId']?.toString(),
      jobType: JobType.values.firstWhere(
        (e) => e.name == json['jobType'],
        orElse: () => JobType.custom,
      ),
      description: json['description'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      location: json['location'] ?? '',
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      status: JobStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => JobStatus.created,
      ),
      scopeClassification: json['scopeClassification'] != null
          ? ScopeClassification.values.firstWhere(
              (e) => e.name == json['scopeClassification'],
              orElse: () => ScopeClassification.normal,
            )
          : null,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      acceptedAt: json['acceptedAt'] != null
          ? DateTime.tryParse(json['acceptedAt'])
          : null,
      startedAt: json['startedAt'] != null
          ? DateTime.tryParse(json['startedAt'])
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.tryParse(json['completedAt'])
          : null,
      closedAt: json['closedAt'] != null
          ? DateTime.tryParse(json['closedAt'])
          : null,
      beforePhotos: List<String>.from(json['beforePhotos'] ?? []),
      afterPhotos: List<String>.from(json['afterPhotos'] ?? []),
      completionNotes: json['completionNotes'],
      progressPercent: (json['progressPercent'] as num?)?.toInt() ?? 0,
      progressNotes: json['progressNotes'],
      categoryName: json['categoryName'],
      subcategoryName: json['subcategoryName'],
      clientName: json['clientName'],
      inspectionSubmittedAt: json['inspectionSubmittedAt'] != null
          ? DateTime.tryParse(json['inspectionSubmittedAt'])
          : null,
      scopeClassifiedAt: json['scopeClassifiedAt'] != null
          ? DateTime.tryParse(json['scopeClassifiedAt'])
          : null,
      quoteSubmittedAt: json['quoteSubmittedAt'] != null
          ? DateTime.tryParse(json['quoteSubmittedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientId': clientId,
      'artisanId': artisanId,
      'categoryId': categoryId,
      'subcategoryId': subcategoryId,
      'jobType': jobType.name,
      'description': description,
      'images': images,
      'location': location,
      'lat': lat,
      'lng': lng,
      'status': status.name,
      'scopeClassification': scopeClassification?.name,
      'createdAt': createdAt.toIso8601String(),
      'acceptedAt': acceptedAt?.toIso8601String(),
      'startedAt': startedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'closedAt': closedAt?.toIso8601String(),
      'beforePhotos': beforePhotos,
      'afterPhotos': afterPhotos,
      'completionNotes': completionNotes,
      'progressPercent': progressPercent,
      'progressNotes': progressNotes,
      'categoryName': categoryName,
      'subcategoryName': subcategoryName,
      'clientName': clientName,
      'inspectionSubmittedAt': inspectionSubmittedAt?.toIso8601String(),
      'scopeClassifiedAt': scopeClassifiedAt?.toIso8601String(),
      'quoteSubmittedAt': quoteSubmittedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    clientId,
    artisanId,
    categoryId,
    subcategoryId,
    jobType,
    description,
    images,
    location,
    lat,
    lng,
    status,
    scopeClassification,
    createdAt,
    acceptedAt,
    startedAt,
    completedAt,
    closedAt,
    beforePhotos,
    afterPhotos,
    completionNotes,
    progressPercent,
    progressNotes,
    categoryName,
    subcategoryName,
    clientName,
    inspectionSubmittedAt,
    scopeClassifiedAt,
    quoteSubmittedAt,
  ];
}

class JobCategory extends Equatable {
  final String id;
  final String name;
  final String? iconUrl;
  final List<JobSubcategory> subcategories;

  const JobCategory({
    required this.id,
    required this.name,
    this.iconUrl,
    this.subcategories = const [],
  });

  factory JobCategory.fromJson(Map<String, dynamic> json) {
    return JobCategory(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      iconUrl: json['iconUrl'],
      subcategories:
          (json['subcategories'] as List?)
              ?.map((e) => JobSubcategory.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'iconUrl': iconUrl,
    'subcategories': subcategories.map((e) => e.toJson()).toList(),
  };

  @override
  List<Object?> get props => [id, name, iconUrl, subcategories];
}

class JobSubcategory extends Equatable {
  final String id;
  final String categoryId;
  final String name;
  final double? basePrice;

  const JobSubcategory({
    required this.id,
    required this.categoryId,
    required this.name,
    this.basePrice,
  });

  factory JobSubcategory.fromJson(Map<String, dynamic> json) {
    return JobSubcategory(
      id: json['id'] ?? '',
      categoryId: json['categoryId'] ?? '',
      name: json['name'] ?? '',
      basePrice: (json['basePrice'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'categoryId': categoryId,
    'name': name,
    'basePrice': basePrice,
  };

  @override
  List<Object?> get props => [id, categoryId, name, basePrice];
}
