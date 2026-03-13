/// Quote lifecycle status.
enum QuoteStatus {
  draft,
  submitted,
  underAdminReview,
  approvedByAdmin,
  sentToClient,
  approvedByClient,
  rejectedByClient,
  expired,
}
