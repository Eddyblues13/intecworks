/// All roles a user can hold in the system.
enum UserRole { client, artisan, supplier }

/// Provider (artisan / supplier) account verification status.
enum VerificationStatus {
  draft,
  otpPending,
  verificationPending,
  verificationUnderReview,
  approved,
  rejected,
  subscriptionRequired, // supplier-only gate
  active,
  suspended,
}

/// Supplier annual subscription status.
enum SubscriptionStatus { none, active, expiringSoon, expired, cancelled }
