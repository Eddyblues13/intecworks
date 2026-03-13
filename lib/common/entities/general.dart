import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

// ── Inspection Report ──
class InspectionReport extends Equatable {
  final String id;
  final String jobId;
  final String artisanId;
  final String findings;
  final List<String> images;
  final ScopeClassification scopeClassification;
  final int estimatedDays;
  final DateTime? submittedAt;

  const InspectionReport({
    required this.id,
    required this.jobId,
    required this.artisanId,
    required this.findings,
    this.images = const [],
    this.scopeClassification = ScopeClassification.normal,
    this.estimatedDays = 2,
    this.submittedAt,
  });

  factory InspectionReport.fromJson(Map<String, dynamic> json) {
    return InspectionReport(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      artisanId: json['artisanId'] ?? '',
      findings: json['findings'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      scopeClassification: ScopeClassification.values.firstWhere(
        (e) => e.name == json['scopeClassification'],
        orElse: () => ScopeClassification.normal,
      ),
      estimatedDays: json['estimatedDays'] ?? 2,
      submittedAt: json['submittedAt'] != null
          ? DateTime.tryParse(json['submittedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'artisanId': artisanId,
    'findings': findings,
    'images': images,
    'scopeClassification': scopeClassification.name,
    'estimatedDays': estimatedDays,
    'submittedAt': submittedAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    jobId,
    artisanId,
    findings,
    images,
    scopeClassification,
    estimatedDays,
    submittedAt,
  ];
}

// ── Completion Proof ──
class CompletionProof extends Equatable {
  final String id;
  final String jobId;
  final String artisanId;
  final List<String> beforeImages;
  final List<String> afterImages;
  final String? notes;
  final DateTime? submittedAt;

  const CompletionProof({
    required this.id,
    required this.jobId,
    required this.artisanId,
    this.beforeImages = const [],
    this.afterImages = const [],
    this.notes,
    this.submittedAt,
  });

  factory CompletionProof.fromJson(Map<String, dynamic> json) {
    return CompletionProof(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      artisanId: json['artisanId'] ?? '',
      beforeImages: List<String>.from(json['beforeImages'] ?? []),
      afterImages: List<String>.from(json['afterImages'] ?? []),
      notes: json['notes'],
      submittedAt: json['submittedAt'] != null
          ? DateTime.tryParse(json['submittedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'artisanId': artisanId,
    'beforeImages': beforeImages,
    'afterImages': afterImages,
    'notes': notes,
    'submittedAt': submittedAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    jobId,
    artisanId,
    beforeImages,
    afterImages,
    notes,
    submittedAt,
  ];
}

// ── Warranty ──
class Warranty extends Equatable {
  final String id;
  final String jobId;
  final String clientId;
  final String type;
  final int durationDays;
  final DateTime startDate;
  final DateTime expiresAt;
  final WarrantyStatus status;

  const Warranty({
    required this.id,
    required this.jobId,
    required this.clientId,
    this.type = 'workmanship',
    this.durationDays = 30,
    required this.startDate,
    required this.expiresAt,
    this.status = WarrantyStatus.active,
  });

  factory Warranty.fromJson(Map<String, dynamic> json) {
    return Warranty(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      clientId: json['clientId'] ?? '',
      type: json['type'] ?? 'workmanship',
      durationDays: json['durationDays'] ?? 30,
      startDate: DateTime.tryParse(json['startDate'] ?? '') ?? DateTime.now(),
      expiresAt: DateTime.tryParse(json['expiresAt'] ?? '') ?? DateTime.now(),
      status: WarrantyStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => WarrantyStatus.active,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'clientId': clientId,
    'type': type,
    'durationDays': durationDays,
    'startDate': startDate.toIso8601String(),
    'expiresAt': expiresAt.toIso8601String(),
    'status': status.name,
  };

  @override
  List<Object?> get props => [
    id,
    jobId,
    clientId,
    type,
    durationDays,
    startDate,
    expiresAt,
    status,
  ];
}

// ── Review ──
class Review extends Equatable {
  final String id;
  final String jobId;
  final String reviewerId;
  final String revieweeId;
  final String role; // e.g. client_reviewing_artisan
  final int rating;
  final String? comment;
  final DateTime? createdAt;

  const Review({
    required this.id,
    required this.jobId,
    required this.reviewerId,
    required this.revieweeId,
    required this.role,
    required this.rating,
    this.comment,
    this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] ?? '',
      jobId: json['jobId'] ?? '',
      reviewerId: json['reviewerId'] ?? '',
      revieweeId: json['revieweeId'] ?? '',
      role: json['role'] ?? '',
      rating: json['rating'] ?? 0,
      comment: json['comment'],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'reviewerId': reviewerId,
    'revieweeId': revieweeId,
    'role': role,
    'rating': rating,
    'comment': comment,
    'createdAt': createdAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    jobId,
    reviewerId,
    revieweeId,
    role,
    rating,
    comment,
    createdAt,
  ];
}

// ── Chat ──
class ChatThread extends Equatable {
  final String id;
  final String jobId;
  final String? jobDescription;
  final List<String> participants;
  final String type; // client_artisan, client_supplier
  final String? participantName;
  final String? participantAvatar;
  final String? participantRole;
  final String? lastMessage;
  final DateTime? lastMessageAt;
  final int unreadCount;
  final bool isFlagged;
  final String? flagReason;
  final DateTime? createdAt;

  const ChatThread({
    required this.id,
    required this.jobId,
    this.jobDescription,
    this.participants = const [],
    required this.type,
    this.participantName,
    this.participantAvatar,
    this.participantRole,
    this.lastMessage,
    this.lastMessageAt,
    this.unreadCount = 0,
    this.isFlagged = false,
    this.flagReason,
    this.createdAt,
  });

  factory ChatThread.fromJson(Map<String, dynamic> json) {
    return ChatThread(
      id: '${json['id'] ?? ''}',
      jobId: '${json['jobId'] ?? ''}',
      jobDescription: json['jobDescription'],
      participants: List<String>.from(json['participants'] ?? []),
      type: json['type'] ?? 'client_artisan',
      participantName: json['participantName'],
      participantAvatar: json['participantAvatar'],
      participantRole: json['participantRole'],
      lastMessage: json['lastMessage'],
      lastMessageAt: json['lastMessageAt'] != null
          ? DateTime.tryParse(json['lastMessageAt'])
          : null,
      unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
      isFlagged: json['isFlagged'] ?? false,
      flagReason: json['flagReason'],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'jobId': jobId,
    'jobDescription': jobDescription,
    'participants': participants,
    'type': type,
    'participantName': participantName,
    'participantAvatar': participantAvatar,
    'participantRole': participantRole,
    'lastMessage': lastMessage,
    'lastMessageAt': lastMessageAt?.toIso8601String(),
    'unreadCount': unreadCount,
    'isFlagged': isFlagged,
    'flagReason': flagReason,
    'createdAt': createdAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    jobId,
    participants,
    type,
    lastMessage,
    lastMessageAt,
    unreadCount,
    isFlagged,
    flagReason,
    createdAt,
  ];
}

class ChatMessage extends Equatable {
  final String id;
  final String threadId;
  final String senderId;
  final String? senderName;
  final String? senderAvatar;
  final String content;
  final String type; // text, image, file, system
  final List<String> attachments;
  final bool isMasked;
  final bool bypassDetected;
  final bool isRead;
  final DateTime? createdAt;
  final DateTime? readAt;

  const ChatMessage({
    required this.id,
    required this.threadId,
    required this.senderId,
    this.senderName,
    this.senderAvatar,
    required this.content,
    this.type = 'text',
    this.attachments = const [],
    this.isMasked = false,
    this.bypassDetected = false,
    this.isRead = false,
    this.createdAt,
    this.readAt,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: '${json['id'] ?? ''}',
      threadId: '${json['threadId'] ?? json['conversationId'] ?? ''}',
      senderId: '${json['senderId'] ?? ''}',
      senderName: json['senderName'],
      senderAvatar: json['senderAvatar'],
      content: json['content'] ?? '',
      type: json['type'] ?? 'text',
      attachments: List<String>.from(json['attachments'] ?? []),
      isMasked: json['isMasked'] ?? false,
      bypassDetected: json['bypassDetected'] ?? false,
      isRead: json['isRead'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
      readAt: json['readAt'] != null ? DateTime.tryParse(json['readAt']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'threadId': threadId,
    'senderId': senderId,
    'senderName': senderName,
    'senderAvatar': senderAvatar,
    'content': content,
    'type': type,
    'attachments': attachments,
    'isMasked': isMasked,
    'bypassDetected': bypassDetected,
    'isRead': isRead,
    'createdAt': createdAt?.toIso8601String(),
    'readAt': readAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    threadId,
    senderId,
    content,
    type,
    isMasked,
    bypassDetected,
    isRead,
    createdAt,
    readAt,
  ];
}

// ── Notification ──
class AppNotification extends Equatable {
  final String id;
  final String userId;
  final NotificationType type;
  final String title;
  final String body;
  final Map<String, dynamic>? data;
  final bool read;
  final DateTime? createdAt;

  const AppNotification({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.body,
    this.data,
    this.read = false,
    this.createdAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      type: NotificationType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => NotificationType.jobMatched,
      ),
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      data: json['data'] != null
          ? Map<String, dynamic>.from(json['data'])
          : null,
      read: json['read'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'type': type.name,
    'title': title,
    'body': body,
    'data': data,
    'read': read,
    'createdAt': createdAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    userId,
    type,
    title,
    body,
    data,
    read,
    createdAt,
  ];
}

// ── Saved Location ──
class SavedLocation extends Equatable {
  final String id;
  final String clientId;
  final String label;
  final String address;
  final double lat;
  final double lng;
  final bool isDefault;
  final DateTime? createdAt;

  const SavedLocation({
    required this.id,
    required this.clientId,
    required this.label,
    required this.address,
    required this.lat,
    required this.lng,
    this.isDefault = false,
    this.createdAt,
  });

  factory SavedLocation.fromJson(Map<String, dynamic> json) {
    return SavedLocation(
      id: json['id'] ?? '',
      clientId: json['clientId'] ?? '',
      label: json['label'] ?? '',
      address: json['address'] ?? '',
      lat: (json['lat'] as num?)?.toDouble() ?? 0.0,
      lng: (json['lng'] as num?)?.toDouble() ?? 0.0,
      isDefault: json['isDefault'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'clientId': clientId,
    'label': label,
    'address': address,
    'lat': lat,
    'lng': lng,
    'isDefault': isDefault,
    'createdAt': createdAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    clientId,
    label,
    address,
    lat,
    lng,
    isDefault,
    createdAt,
  ];
}

// ── Favorite Artisan ──
class FavoriteArtisan extends Equatable {
  final String id;
  final String clientId;
  final String artisanId;
  final DateTime? createdAt;

  const FavoriteArtisan({
    required this.id,
    required this.clientId,
    required this.artisanId,
    this.createdAt,
  });

  factory FavoriteArtisan.fromJson(Map<String, dynamic> json) {
    return FavoriteArtisan(
      id: json['id'] ?? '',
      clientId: json['clientId'] ?? '',
      artisanId: json['artisanId'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'clientId': clientId,
    'artisanId': artisanId,
    'createdAt': createdAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [id, clientId, artisanId, createdAt];
}

// ── Transaction ──
class Transaction extends Equatable {
  final String id;
  final String userId;
  final String type;
  final double amount;
  final String? reference;
  final String? status;
  final String? description;
  final DateTime? createdAt;

  const Transaction({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    this.reference,
    this.status,
    this.description,
    this.createdAt,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      type: json['type'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      reference: json['reference'],
      status: json['status'],
      description: json['description'],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'type': type,
    'amount': amount,
    'reference': reference,
    'status': status,
    'description': description,
    'createdAt': createdAt?.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    userId,
    type,
    amount,
    reference,
    status,
    description,
    createdAt,
  ];
}
