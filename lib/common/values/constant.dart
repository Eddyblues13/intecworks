class AppConstants {
  AppConstants._();

  // ── API ──
  static const String apiBaseUrl = 'http://localhost:8000/api/v1/';
  static const String uploadsBaseUrl = '${apiBaseUrl}uploads/';

  // ── Storage Keys ──
  static const String storageDeviceFirstOpen = 'device_first_open';
  static const String storageUserTokenKey = 'user_token_key';
  static const String storageRefreshTokenKey = 'refresh_token_key';
  static const String storageUserProfileKey = 'user_profile_key';
  static const String storageUserRoleKey = 'user_role_key';

  // ── Timeouts ──
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // ── OTP ──
  static const int otpLength = 6;
  static const int otpResendCooldownSeconds = 60;

  // ── Job Rules ──
  static const int artisanMaxConcurrentJobs = 3;
  static const int artisanMaxActiveJobs = 2;
  static const int artisanMaxScheduledJobs = 1;
  static const int artisanMatchRadiusKm = 15;
  static const int inspectionDeadlineHours = 36;
  static const int projectReferralDeadlineHours = 48;
  static const int quoteAdminReviewTargetHours = 4;
  static const int quoteClientApprovalDeadlineHours = 48;
  static const int workCommenceDeadlineHours = 48;

  // ── Warranty ──
  static const int defaultWarrantyDays = 30;
}
