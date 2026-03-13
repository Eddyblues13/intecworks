/// Escrow lifecycle status.
enum EscrowStatus {
  notStarted,
  depositRequired,
  partiallyFunded,
  fullyFunded,
  awaitingQuoteApproval,
  awaitingRemainingBalance,
  heldInEscrow,
  readyForRelease,
  partiallyReleased,
  released,
  refunded,
  disputed,
}

/// Individual escrow transaction type.
enum EscrowTransactionType {
  deposit,
  remainingBalance,
  materialFunding,
  releaseArtisan,
  releaseSupplier,
  refund,
  commissionDeduction,
}

/// Generic financial transaction type.
enum TransactionType { payment, payout, refund, subscription, commission }
