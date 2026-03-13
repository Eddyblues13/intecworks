/// Material request status.
enum MaterialRequestStatus {
  pending,
  quotesReceived,
  supplierSelected,
  funded,
  fulfilled,
  cancelled,
}

/// Supplier order lifecycle status.
enum SupplierOrderStatus {
  requestReceived,
  quoteSubmitted,
  quoteSelected,
  awaitingClientFunding,
  funded,
  outForDelivery,
  delivered,
  awaitingConfirmation,
  payoutReleased,
  cancelled,
  disputed,
}

/// Supplier quote status.
enum SupplierQuoteStatus {
  pending,
  submitted,
  selected,
  rejected,
  expired,
}
