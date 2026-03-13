// ── Auth BLoC ──
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/auth_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/global.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState()) {
    on<AuthRoleSelected>(_onRoleSelected);
    on<AuthRegisterRequested>(_onRegister);
    on<AuthOtpSubmitted>(_onOtpSubmit);
    on<AuthOtpResendRequested>(_onOtpResend);
    on<AuthLoginRequested>(_onLogin);
    on<AuthForgotPasswordRequested>(_onForgotPassword);
    on<AuthResetPasswordSubmitted>(_onResetPassword);
    on<AuthTogglePasswordVisibility>(_onTogglePassword);
    on<AuthToggleConfirmPasswordVisibility>(_onToggleConfirmPassword);
    on<AuthLogoutRequested>(_onLogout);
    on<AuthSessionRestored>(_onSessionRestore);
  }

  void _onRoleSelected(AuthRoleSelected event, Emitter<AuthState> emit) {
    emit(state.copyWith(selectedRole: event.role));
  }

  Future<void> _onRegister(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final response = await AuthAPI.register(
        fullName: event.fullName,
        email: event.email,
        phone: event.phone,
        password: event.password,
        location: event.location,
        role: event.role.name,
      );
      final verificationId = response['verificationId'] as String? ?? '';
      emit(
        state.copyWith(
          status: AuthStatus.otpSent,
          verificationId: verificationId,
          selectedRole: event.role,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onOtpSubmit(
    AuthOtpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final response = await AuthAPI.verifyOtp(
        verificationId: event.verificationId,
        otp: event.otp,
      );

      // Parse user + tokens from response
      final user = User.fromJson(response['user'] ?? {});
      final accessToken = response['accessToken'] as String? ?? '';
      final refreshToken = response['refreshToken'] as String? ?? '';

      // Persist session
      await Global.storageService.setUserToken(accessToken);
      await Global.storageService.setRefreshToken(refreshToken);
      await Global.storageService.setUserProfile(user);
      await Global.storageService.setUserRole(user.role);

      emit(state.copyWith(status: AuthStatus.otpVerified, user: user));
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onOtpResend(
    AuthOtpResendRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final response = await AuthAPI.resendOtp(event.verificationId);
      final newVerificationId =
          response['verificationId'] as String? ?? event.verificationId;
      emit(
        state.copyWith(
          verificationId: newVerificationId,
          otpResendCountdown: 60,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onLogin(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final response = await AuthAPI.login(
        emailOrPhone: event.emailOrPhone,
        password: event.password,
      );

      final user = User.fromJson(response['user'] ?? {});
      final accessToken = response['accessToken'] as String? ?? '';
      final refreshToken = response['refreshToken'] as String? ?? '';

      // Persist session
      await Global.storageService.setUserToken(accessToken);
      await Global.storageService.setRefreshToken(refreshToken);
      await Global.storageService.setUserProfile(user);
      await Global.storageService.setUserRole(user.role);

      emit(state.copyWith(status: AuthStatus.authenticated, user: user));
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onForgotPassword(
    AuthForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      await AuthAPI.forgotPassword(event.email);
      emit(state.copyWith(status: AuthStatus.passwordResetSent));
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onResetPassword(
    AuthResetPasswordSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      await AuthAPI.resetPassword(
        token: event.token,
        email: event.email,
        newPassword: event.newPassword,
      );
      emit(state.copyWith(status: AuthStatus.passwordResetComplete));
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }

  void _onTogglePassword(
    AuthTogglePasswordVisibility event,
    Emitter<AuthState> emit,
  ) {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  void _onToggleConfirmPassword(
    AuthToggleConfirmPasswordVisibility event,
    Emitter<AuthState> emit,
  ) {
    emit(state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword));
  }

  Future<void> _onLogout(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await Global.storageService.clearSession();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }

  Future<void> _onSessionRestore(
    AuthSessionRestored event,
    Emitter<AuthState> emit,
  ) async {
    final user = Global.storageService.getUserProfile();
    if (user != null && Global.storageService.getIsLoggedIn()) {
      emit(state.copyWith(status: AuthStatus.authenticated, user: user));
    } else {
      emit(const AuthState(status: AuthStatus.unauthenticated));
    }
  }
}
