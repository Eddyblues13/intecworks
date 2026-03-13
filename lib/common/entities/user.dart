import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

class User extends Equatable {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final UserRole role;
  final String? avatarUrl;
  final String? location;
  final double? lat;
  final double? lng;
  final VerificationStatus accountStatus;
  final String? accessToken;
  final String? refreshToken;
  final DateTime? createdAt;

  const User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    this.avatarUrl,
    this.location,
    this.lat,
    this.lng,
    this.accountStatus = VerificationStatus.draft,
    this.accessToken,
    this.refreshToken,
    this.createdAt,
  });

  User copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    UserRole? role,
    String? avatarUrl,
    String? location,
    double? lat,
    double? lng,
    VerificationStatus? accountStatus,
    String? accessToken,
    String? refreshToken,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      location: location ?? this.location,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      accountStatus: accountStatus ?? this.accountStatus,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.client,
      ),
      avatarUrl: json['avatarUrl'],
      location: json['location'],
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      accountStatus: VerificationStatus.values.firstWhere(
        (e) => e.name == json['accountStatus'],
        orElse: () => VerificationStatus.draft,
      ),
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.name,
      'avatarUrl': avatarUrl,
      'location': location,
      'lat': lat,
      'lng': lng,
      'accountStatus': accountStatus.name,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    fullName,
    email,
    phone,
    role,
    avatarUrl,
    location,
    lat,
    lng,
    accountStatus,
    accessToken,
    refreshToken,
    createdAt,
  ];
}
