// ── Auth BLoC Events ──
import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

// ── Role Selection ──
class AuthRoleSelected extends AuthEvent {
  final UserRole role;
  const AuthRoleSelected(this.role);

  @override
  List<Object?> get props => [role];
}

// ── Registration ──
class AuthRegisterRequested extends AuthEvent {
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String location;
  final UserRole role;

  const AuthRegisterRequested({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.location,
    required this.role,
  });

  @override
  List<Object?> get props => [fullName, email, phone, password, location, role];
}

// ── OTP ──
class AuthOtpSubmitted extends AuthEvent {
  final String otp;
  final String verificationId;

  const AuthOtpSubmitted({required this.otp, required this.verificationId});

  @override
  List<Object?> get props => [otp, verificationId];
}

class AuthOtpResendRequested extends AuthEvent {
  final String verificationId;
  const AuthOtpResendRequested(this.verificationId);

  @override
  List<Object?> get props => [verificationId];
}

// ── Login ──
class AuthLoginRequested extends AuthEvent {
  final String emailOrPhone;
  final String password;

  const AuthLoginRequested({
    required this.emailOrPhone,
    required this.password,
  });

  @override
  List<Object?> get props => [emailOrPhone, password];
}

// ── Forgot Password ──
class AuthForgotPasswordRequested extends AuthEvent {
  final String email;
  const AuthForgotPasswordRequested(this.email);

  @override
  List<Object?> get props => [email];
}

class AuthResetPasswordSubmitted extends AuthEvent {
  final String token;
  final String email;
  final String newPassword;

  const AuthResetPasswordSubmitted({
    required this.token,
    required this.email,
    required this.newPassword,
  });

  @override
  List<Object?> get props => [token, email, newPassword];
}

// ── Password Visibility ──
class AuthTogglePasswordVisibility extends AuthEvent {
  const AuthTogglePasswordVisibility();
}

class AuthToggleConfirmPasswordVisibility extends AuthEvent {
  const AuthToggleConfirmPasswordVisibility();
}

// ── Logout ──
class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

// ── Session Restore ──
class AuthSessionRestored extends AuthEvent {
  const AuthSessionRestored();
}
