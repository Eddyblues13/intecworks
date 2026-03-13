// ── Auth API ──
// All authentication-related API calls.
import 'package:intecworks/common/utils/http_util.dart';

class AuthAPI {
  AuthAPI._();

  /// Register a new user.
  static Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String location,
    required String role,
  }) async {
    final response = await HttpUtil().post(
      'auth/register',
      data: {
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'password': password,
        'location': location,
        'role': role,
      },
    );
    return response ?? {};
  }

  /// Verify OTP after registration.
  static Future<Map<String, dynamic>> verifyOtp({
    required String verificationId,
    required String otp,
  }) async {
    final response = await HttpUtil().post(
      'auth/verify-otp',
      data: {'verificationId': verificationId, 'otp': otp},
    );
    return response ?? {};
  }

  /// Resend OTP. Returns the new verificationId.
  static Future<Map<String, dynamic>> resendOtp(String verificationId) async {
    final response = await HttpUtil().post(
      'auth/resend-otp',
      data: {'verificationId': verificationId},
    );
    return response ?? {};
  }

  /// Login.
  static Future<Map<String, dynamic>> login({
    required String emailOrPhone,
    required String password,
  }) async {
    final response = await HttpUtil().post(
      'auth/login',
      data: {'emailOrPhone': emailOrPhone, 'password': password},
    );
    return response ?? {};
  }

  /// Forgot password — request reset link.
  static Future<void> forgotPassword(String email) async {
    await HttpUtil().post('auth/forgot-password', data: {'email': email});
  }

  /// Reset password with token.
  static Future<void> resetPassword({
    required String token,
    required String email,
    required String newPassword,
  }) async {
    await HttpUtil().post(
      'auth/reset-password',
      data: {'token': token, 'email': email, 'newPassword': newPassword},
    );
  }

  /// Refresh access token.
  static Future<Map<String, dynamic>> refreshToken(String refreshToken) async {
    final response = await HttpUtil().post(
      'auth/refresh-token',
      data: {'refreshToken': refreshToken},
    );
    return response ?? {};
  }
}
