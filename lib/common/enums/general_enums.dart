/// Warranty status.
enum WarrantyStatus { active, expired, claimed }

/// Trust score tier.
enum TrustTier { bronze, silver, gold, platinum }

/// Notification event type (maps to deep-link targets).
enum NotificationType {
  jobMatched,
  jobAccepted,
  inspectionSubmitted,
  quoteSubmitted,
  quoteUnderReview,
  quoteApprovedByAdmin,
  quoteApprovedByClient,
  quoteRejected,
  escrowFunded,
  materialRequestReceived,
  supplierQuoteReceived,
  materialFunded,
  deliveryProofUploaded,
  deliveryConfirmed,
  workCompleted,
  jobCompleted,
  payoutReleased,
  disputeOpened,
  disputeResolved,
  cancellationSettled,
  verificationApproved,
  verificationRejected,
  subscriptionExpiring,
  subscriptionExpired,
  trustScoreChanged,
  accountSuspended,
  chatMessage,
  chatFlagged,
}
