/// Whether the job is fixed-price or custom.
enum JobType { fixedPrice, custom }

/// Full job lifecycle status — matches Laravel service_jobs.status ENUM exactly.
enum JobStatus {
  created,
  open,
  pending,
  matched,
  accepted,

  // ── Inspection ──
  inspectionScheduled,
  inspected,

  // ── Scope & Quote ──
  scopeClassified,
  quoted,
  quoteAdminReview,
  quoteReady,
  quoteApproved,
  quoteRejected,

  // ── Funding & Execution ──
  escrowFunded,
  workInProgress,

  // ── Completion ──
  completionPending,
  completionApproved,
  completed,
  closed,

  // ── Negative terminals ──
  cancelled,
  disputed,
  referred,
}

/// Scope classification after artisan inspection.
enum ScopeClassification {
  normal, // ≤ 2 days
  custom, // ≤ 5 days
  projectReferral, // > 5 days
}

/// Job match status for a single artisan.
enum JobMatchStatus { pending, accepted, declined, expired }
