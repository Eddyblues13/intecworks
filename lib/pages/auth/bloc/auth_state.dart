// ── Auth BLoC State ──
import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';
import 'package:intecworks/common/entities/entities.dart';

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  otpSent,
  otpVerified,
  registered,
  passwordResetSent,
  passwordResetComplete,
  error,
}

class AuthState extends Equatable {
  final AuthStatus status;
  final User? user;
  final UserRole? selectedRole;
  final String? verificationId;
  final String? errorMessage;
  final int otpResendCountdown;
  final bool obscurePassword;
  final bool obscureConfirmPassword;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.selectedRole,
    this.verificationId,
    this.errorMessage,
    this.otpResendCountdown = 0,
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    UserRole? selectedRole,
    String? verificationId,
    String? errorMessage,
    int? otpResendCountdown,
    bool? obscurePassword,
    bool? obscureConfirmPassword,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      selectedRole: selectedRole ?? this.selectedRole,
      verificationId: verificationId ?? this.verificationId,
      errorMessage: errorMessage,
      otpResendCountdown: otpResendCountdown ?? this.otpResendCountdown,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirmPassword:
          obscureConfirmPassword ?? this.obscureConfirmPassword,
    );
  }

  @override
  List<Object?> get props => [
    status,
    user,
    selectedRole,
    verificationId,
    errorMessage,
    otpResendCountdown,
    obscurePassword,
    obscureConfirmPassword,
  ];
}
