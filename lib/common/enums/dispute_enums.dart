/// Dispute lifecycle status.
enum DisputeStatus {
  none,
  opened,
  awaitingEvidence,
  underReview,
  resolvedClientFavor,
  resolvedArtisanFavor,
  resolvedSupplierFavor,
  splitSettlement,
  closed,
}

/// Who cancelled.
enum CancelledBy { client, artisan }

/// Cancellation outcome type.
enum CancellationOutcome {
  cancelledByClientPreWork,
  cancelledByClientPostWork,
  cancelledByArtisanValidGrounds,
  cancelledByArtisanNoGrounds,
  awaitingAdminValuation,
  settled,
}

/// Valid artisan cancellation grounds.
enum ArtisanCancellationGround {
  unsafeSite,
  clientAbuse,
  offPlatformDemand,
  other,
}
