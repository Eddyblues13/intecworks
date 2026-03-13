// ══════════════════════════════════════════════════════════════════════════
//  PHASE 2 — FULL SCREEN INVENTORY WITH FILE NAMING MAP
// ══════════════════════════════════════════════════════════════════════════
//
//  Conventions derived from existing project:
//    ● Folder:  lib/pages/{role_or_module}/{feature}/
//    ● BLoC:    bloc/{feature}_bloc.dart, {feature}_event.dart, {feature}_state.dart, bloc.dart
//    ● Page:    {descriptive_snake_case}.dart
//    ● Widget:  widgets/{widget_name}.dart  (feature-level reusable widgets)
//    ● API:     lib/common/apis/{module}_api.dart
//    ● Entity:  lib/common/entities/{domain}.dart
//    ● Route:   AppRoutes.{camelCase} → '/{kebab-case}'
//
//  Symbols:
//    ✅  = exists in Phase 1
//    🔲  = new screen to build
//    🧩  = shared widget to extract
//    📡  = API endpoint backing screen
//
// ══════════════════════════════════════════════════════════════════════════


// ─────────────────────────────────────────────
//  A. ONBOARDING & AUTH (6 screens)
// ─────────────────────────────────────────────
//
//  #  Route                    File                                                    BLoC            Status
//  ── ─────────────────────    ──────────────────────────────────────────────────────   ──────────────  ──────
//  1  /welcome                 pages/onboarding/welcome.dart                            OnboardingBloc  ✅
//  2  /role-selection           pages/auth/role_selection.dart                           —               ✅
//  3  /register                 pages/auth/register.dart                                 AuthBloc        ✅
//  4  /otp-verification         pages/auth/otp_verification.dart                         AuthBloc        ✅
//  5  /login                    pages/auth/login.dart                                    AuthBloc        ✅
//  6  /forgot-password          pages/auth/forgot_password.dart                          AuthBloc        ✅
//
//  Supporting:
//    ✅ pages/auth/bloc/auth_bloc.dart
//    ✅ pages/auth/bloc/auth_event.dart
//    ✅ pages/auth/bloc/auth_state.dart
//    ✅ pages/onboarding/bloc/onboarding_bloc.dart
//    ✅ pages/onboarding/bloc/onboarding_event.dart
//    ✅ pages/onboarding/bloc/onboarding_state.dart


// ─────────────────────────────────────────────
//  B. VERIFICATION FLOW (4 screens)
// ─────────────────────────────────────────────
//
//  #  Route                          File                                                           BLoC               Status
//  ── ──────────────────────────     ─────────────────────────────────────────────────────────────   ─────────────────  ──────
//  7  /verification-upload            pages/verification/verification_upload.dart                     VerificationBloc   ✅
//  8  /verification-pending           pages/verification/verification_pending.dart                    —                  ✅
//  9  /verification-rejected          pages/verification/verification_rejected.dart                   VerificationBloc   ✅
// 10  /verification-approved          pages/verification/verification_approved.dart                   —                  ✅


// ─────────────────────────────────────────────
//  C. SUBSCRIPTION (3 screens)
// ─────────────────────────────────────────────
//
//  #  Route                          File                                                           BLoC               Status
//  ── ──────────────────────────     ─────────────────────────────────────────────────────────────   ─────────────────  ──────
// 11  /subscription-required          pages/subscription/subscription_required.dart                   SubscriptionBloc   ✅
// 12  /subscription-payment           pages/subscription/subscription_payment.dart                    SubscriptionBloc   🔲
// 13  /subscription-expired           pages/subscription/subscription_expired.dart                    SubscriptionBloc   ✅


// ─────────────────────────────────────────────
//  D. ACCOUNT STATUS (1 screen)
// ─────────────────────────────────────────────
//
//  #  Route                          File                                                           BLoC               Status
//  ── ──────────────────────────     ─────────────────────────────────────────────────────────────   ─────────────────  ──────
// 14  /account-suspended              pages/account/account_suspended.dart                           —                  ✅


// ═══════════════════════════════════════════════════════════════════════
//  E. CLIENT SCREENS (26 screens)
// ═══════════════════════════════════════════════════════════════════════

// ── E1. Client Home ──
//  #  Route                          File                                                           BLoC               Status
//  ── ──────────────────────────     ─────────────────────────────────────────────────────────────   ─────────────────  ──────
// 15  /client-home                    pages/client/home/client_home.dart                              ClientHomeBloc     ✅

// ── E2. Job Creation Wizard (5 screens) ──
//  16  /job-create-category           pages/client/job_create/job_create_category.dart                JobCreateBloc      🔲
//  17  /job-create-subcategory        pages/client/job_create/job_create_subcategory.dart             JobCreateBloc      🔲
//  18  /job-create-details            pages/client/job_create/job_create_details.dart                 JobCreateBloc      🔲
//  19  /job-create-review             pages/client/job_create/job_create_review.dart                  JobCreateBloc      🔲
//  20  /job-create-confirm            pages/client/job_create/job_create_confirm.dart                 JobCreateBloc      🔲
//
//  BLoC:
//    🔲 pages/client/job_create/bloc/job_create_bloc.dart
//    🔲 pages/client/job_create/bloc/job_create_event.dart
//    🔲 pages/client/job_create/bloc/job_create_state.dart
//    🔲 pages/client/job_create/bloc/bloc.dart

// ── E3. Job Management (3 screens) ──
//  21  /job-list                      pages/client/jobs/job_list.dart                                 ClientJobsBloc     🔲
//  22  /job-detail                    pages/client/jobs/job_detail.dart                               ClientJobsBloc     🔲
//  23  /job-tracking                  pages/client/jobs/job_tracking.dart                             ClientJobsBloc     🔲
//
//  BLoC:
//    🔲 pages/client/jobs/bloc/client_jobs_bloc.dart
//    🔲 pages/client/jobs/bloc/client_jobs_event.dart
//    🔲 pages/client/jobs/bloc/client_jobs_state.dart
//    🔲 pages/client/jobs/bloc/bloc.dart

// ── E4. Escrow / Funding (3 screens) ──
//  24  /escrow-funding                pages/client/escrow/escrow_funding.dart                         EscrowBloc         🔲
//  25  /escrow-fund-remaining         pages/client/escrow/escrow_fund_remaining.dart                  EscrowBloc         🔲
//  26  /escrow-status                 pages/client/escrow/escrow_status.dart                          EscrowBloc         🔲
//
//  BLoC:
//    🔲 pages/client/escrow/bloc/escrow_bloc.dart
//    🔲 pages/client/escrow/bloc/escrow_event.dart
//    🔲 pages/client/escrow/bloc/escrow_state.dart
//    🔲 pages/client/escrow/bloc/bloc.dart

// ── E5. Quote Review (3 screens) ──
//  27  /quote-review                  pages/client/quotes/quote_review.dart                           ClientQuoteBloc    🔲
//  28  /quote-approve-reject          pages/client/quotes/quote_approve_reject.dart                   ClientQuoteBloc    🔲
//  29  /quote-expired                 pages/client/quotes/quote_expired.dart                          —                  🔲
//
//  BLoC:
//    🔲 pages/client/quotes/bloc/client_quote_bloc.dart
//    🔲 pages/client/quotes/bloc/client_quote_event.dart
//    🔲 pages/client/quotes/bloc/client_quote_state.dart
//    🔲 pages/client/quotes/bloc/bloc.dart

// ── E6. Material Tracking (4 screens) ──
//  30  /material-supplier-options     pages/client/materials/material_supplier_options.dart            ClientMaterialBloc 🔲
//  31  /material-approve              pages/client/materials/material_approve.dart                    ClientMaterialBloc 🔲
//  32  /material-delivery-tracking    pages/client/materials/material_delivery_tracking.dart          ClientMaterialBloc 🔲
//  33  /delivery-confirmation         pages/client/materials/delivery_confirmation.dart               ClientMaterialBloc 🔲
//
//  BLoC:
//    🔲 pages/client/materials/bloc/client_material_bloc.dart
//    🔲 pages/client/materials/bloc/client_material_event.dart
//    🔲 pages/client/materials/bloc/client_material_state.dart
//    🔲 pages/client/materials/bloc/bloc.dart

// ── E7. Completion & Reviews (2 screens) ──
//  34  /work-completion-review        pages/client/completion/work_completion_review.dart             CompletionBloc     🔲
//  35  /review-artisan                pages/client/reviews/review_artisan.dart                        ReviewBloc         🔲
//  36  /review-supplier               pages/client/reviews/review_supplier.dart                       ReviewBloc         🔲
//
//  BLoC:
//    🔲 pages/client/completion/bloc/completion_bloc.dart  (+ event/state/bloc.dart)
//    🔲 pages/client/reviews/bloc/review_bloc.dart         (+ event/state/bloc.dart)

// ── E8. Warranty (2 screens) ──
//  37  /warranty-list                 pages/client/warranty/warranty_list.dart                         WarrantyBloc       🔲
//  38  /warranty-detail               pages/client/warranty/warranty_detail.dart                       WarrantyBloc       🔲
//
//  BLoC:
//    🔲 pages/client/warranty/bloc/warranty_bloc.dart      (+ event/state/bloc.dart)

// ── E9. Favorites & Locations (4 screens) ──
//  39  /favorite-artisans             pages/client/favorites/favorite_artisans.dart                    FavoritesBloc      🔲
//  40  /artisan-public-profile        pages/client/favorites/artisan_public_profile.dart              —                  🔲
//  41  /saved-locations               pages/client/locations/saved_locations.dart                      LocationsBloc      🔲
//  42  /add-edit-location             pages/client/locations/add_edit_location.dart                    LocationsBloc      🔲
//
//  BLoC:
//    🔲 pages/client/favorites/bloc/favorites_bloc.dart    (+ event/state/bloc.dart)
//    🔲 pages/client/locations/bloc/locations_bloc.dart    (+ event/state/bloc.dart)


// ═══════════════════════════════════════════════════════════════════════
//  F. ARTISAN SCREENS (28 screens)
// ═══════════════════════════════════════════════════════════════════════

// ── F1. Artisan Home ──
//  #  Route                          File                                                           BLoC               Status
//  ── ──────────────────────────     ─────────────────────────────────────────────────────────────   ─────────────────  ──────
// 43  /artisan-home                   pages/artisan/home/artisan_home.dart                            ArtisanHomeBloc    ✅

// ── F2. Incoming Jobs (3 screens) ──
//  44  /incoming-job-list             pages/artisan/incoming_jobs/incoming_job_list.dart               IncomingJobsBloc   🔲
//  45  /incoming-job-detail           pages/artisan/incoming_jobs/incoming_job_detail.dart             IncomingJobsBloc   🔲
//  46  /job-accepted                  pages/artisan/incoming_jobs/job_accepted.dart                    —                  🔲
//
//  BLoC:
//    🔲 pages/artisan/incoming_jobs/bloc/incoming_jobs_bloc.dart  (+ event/state/bloc.dart)

// ── F3. Workload Management (2 screens) ──
//  47  /workload-dashboard            pages/artisan/workload/workload_dashboard.dart                   WorkloadBloc       🔲
//  48  /workload-max-reached          pages/artisan/workload/workload_max_reached.dart                 —                  🔲
//
//  BLoC:
//    🔲 pages/artisan/workload/bloc/workload_bloc.dart    (+ event/state/bloc.dart)

// ── F4. Inspection (2 screens) ──
//  49  /inspection-form               pages/artisan/inspection/inspection_form.dart                    InspectionBloc     🔲
//  50  /scope-classification          pages/artisan/inspection/scope_classification.dart               InspectionBloc     🔲
//
//  BLoC:
//    🔲 pages/artisan/inspection/bloc/inspection_bloc.dart  (+ event/state/bloc.dart)

// ── F5. Project Referral (2 screens) ──
//  51  /project-referral-form         pages/artisan/referral/project_referral_form.dart                ReferralBloc       🔲
//  52  /project-referral-submitted    pages/artisan/referral/project_referral_submitted.dart           —                  🔲
//
//  BLoC:
//    🔲 pages/artisan/referral/bloc/referral_bloc.dart    (+ event/state/bloc.dart)

// ── F6. Quote Authoring (8 screens) ──
//  53  /quote-create                  pages/artisan/quotes/quote_create.dart                           ArtisanQuoteBloc   🔲
//  54  /quote-item-add                pages/artisan/quotes/quote_item_add.dart                         ArtisanQuoteBloc   🔲
//  55  /quote-preview                 pages/artisan/quotes/quote_preview.dart                          ArtisanQuoteBloc   🔲
//  56  /quote-submitted               pages/artisan/quotes/quote_submitted.dart                        —                  🔲
//  57  /quote-under-admin-review      pages/artisan/quotes/quote_under_admin_review.dart               —                  🔲
//  58  /quote-rejected-by-admin       pages/artisan/quotes/quote_rejected_by_admin.dart                ArtisanQuoteBloc   🔲
//  59  /quote-client-pending          pages/artisan/quotes/quote_client_pending.dart                   —                  🔲
//  60  /quote-approved-by-client      pages/artisan/quotes/quote_approved_by_client.dart               —                  🔲
//  61  /quote-rejected-by-client      pages/artisan/quotes/quote_rejected_by_client.dart               —                  🔲
//
//  BLoC:
//    🔲 pages/artisan/quotes/bloc/artisan_quote_bloc.dart  (+ event/state/bloc.dart)

// ── F7. Material Requests (3 screens) ──
//  62  /material-request-form         pages/artisan/materials/material_request_form.dart               ArtisanMaterialBloc 🔲
//  63  /material-request-status       pages/artisan/materials/material_request_status.dart             ArtisanMaterialBloc 🔲
//  64  /material-delivery-confirm     pages/artisan/materials/material_delivery_confirm.dart           ArtisanMaterialBloc 🔲
//
//  BLoC:
//    🔲 pages/artisan/materials/bloc/artisan_material_bloc.dart  (+ event/state/bloc.dart)

// ── F8. Work Execution (3 screens) ──
//  65  /work-execution                pages/artisan/work/work_execution.dart                           WorkBloc           🔲
//  66  /completion-proof-upload       pages/artisan/work/completion_proof_upload.dart                  WorkBloc           🔲
//  67  /work-completed                pages/artisan/work/work_completed.dart                           —                  🔲
//
//  BLoC:
//    🔲 pages/artisan/work/bloc/work_bloc.dart            (+ event/state/bloc.dart)

// ── F9. Active Jobs (2 screens) ──
//  68  /active-job-list               pages/artisan/active_jobs/active_job_list.dart                   ActiveJobsBloc     🔲
//  69  /active-job-detail             pages/artisan/active_jobs/active_job_detail.dart                 ActiveJobsBloc     🔲
//
//  BLoC:
//    🔲 pages/artisan/active_jobs/bloc/active_jobs_bloc.dart  (+ event/state/bloc.dart)

// ── F10. Artisan Profile & Earnings (5 screens) ──
//  70  /artisan-profile               pages/artisan/profile/artisan_profile.dart                       ArtisanProfileBloc 🔲
//  71  /edit-artisan-profile          pages/artisan/profile/edit_artisan_profile.dart                  ArtisanProfileBloc 🔲
//  72  /trust-score                   pages/artisan/profile/trust_score.dart                           —                  🔲
//  73  /earnings-artisan              pages/artisan/earnings/earnings_artisan.dart                      EarningsBloc       🔲
//  74  /earnings-detail               pages/artisan/earnings/earnings_detail.dart                      EarningsBloc       🔲
//  75  /payout-history                pages/artisan/earnings/payout_history.dart                       EarningsBloc       🔲
//
//  BLoC:
//    🔲 pages/artisan/profile/bloc/artisan_profile_bloc.dart    (+ event/state/bloc.dart)
//    🔲 pages/artisan/earnings/bloc/earnings_bloc.dart          (+ event/state/bloc.dart)


// ═══════════════════════════════════════════════════════════════════════
//  G. SUPPLIER SCREENS (18 screens)
// ═══════════════════════════════════════════════════════════════════════

// ── G1. Supplier Home ──
//  #  Route                          File                                                           BLoC               Status
//  ── ──────────────────────────     ─────────────────────────────────────────────────────────────   ─────────────────  ──────
// 76  /supplier-home                  pages/supplier/home/supplier_home.dart                           SupplierHomeBloc   ✅

// ── G2. Incoming Material Requests (2 screens) ──
//  77  /incoming-material-requests    pages/supplier/incoming_requests/incoming_material_requests.dart  IncomingRequestsBloc 🔲
//  78  /material-request-detail       pages/supplier/incoming_requests/material_request_detail.dart    IncomingRequestsBloc 🔲
//
//  BLoC:
//    🔲 pages/supplier/incoming_requests/bloc/incoming_requests_bloc.dart  (+ event/state/bloc.dart)

// ── G3. Supplier Quote (2 screens) ──
//  79  /supplier-quote-create         pages/supplier/quotes/supplier_quote_create.dart                  SupplierQuoteBloc 🔲
//  80  /supplier-quote-submitted      pages/supplier/quotes/supplier_quote_submitted.dart               —                🔲
//
//  BLoC:
//    🔲 pages/supplier/quotes/bloc/supplier_quote_bloc.dart  (+ event/state/bloc.dart)

// ── G4. Order Management (7 screens) ──
//  81  /supplier-order-list           pages/supplier/orders/supplier_order_list.dart                    SupplierOrderBloc 🔲
//  82  /supplier-order-detail         pages/supplier/orders/supplier_order_detail.dart                  SupplierOrderBloc 🔲
//  83  /order-awaiting-funding        pages/supplier/orders/order_awaiting_funding.dart                 —                🔲
//  84  /active-order                  pages/supplier/orders/active_order.dart                           SupplierOrderBloc 🔲
//  85  /delivery-prep                 pages/supplier/orders/delivery_prep.dart                          SupplierOrderBloc 🔲
//  86  /delivery-proof-upload         pages/supplier/orders/delivery_proof_upload.dart                  SupplierOrderBloc 🔲
//  87  /delivery-awaiting-confirm     pages/supplier/orders/delivery_awaiting_confirm.dart              —                🔲
//  88  /order-completed               pages/supplier/orders/order_completed.dart                        —                🔲
//  89  /order-cancelled               pages/supplier/orders/order_cancelled.dart                        —                🔲
//
//  BLoC:
//    🔲 pages/supplier/orders/bloc/supplier_order_bloc.dart  (+ event/state/bloc.dart)

// ── G5. Supplier Profile & Catalog (5 screens) ──
//  90  /supplier-profile              pages/supplier/profile/supplier_profile.dart                      SupplierProfileBloc 🔲
//  91  /edit-supplier-profile         pages/supplier/profile/edit_supplier_profile.dart                 SupplierProfileBloc 🔲
//  92  /product-catalog               pages/supplier/catalog/product_catalog.dart                       CatalogBloc        🔲
//  93  /add-edit-product              pages/supplier/catalog/add_edit_product.dart                      CatalogBloc        🔲
//  94  /compliance-score              pages/supplier/profile/compliance_score.dart                      —                  🔲

//  BLoC:
//    🔲 pages/supplier/profile/bloc/supplier_profile_bloc.dart  (+ event/state/bloc.dart)
//    🔲 pages/supplier/catalog/bloc/catalog_bloc.dart           (+ event/state/bloc.dart)

// ── G6. Supplier Earnings (1 screen) ──
//  95  /earnings-supplier             pages/supplier/earnings/earnings_supplier.dart                    SupplierEarningsBloc 🔲
//
//  BLoC:
//    🔲 pages/supplier/earnings/bloc/supplier_earnings_bloc.dart  (+ event/state/bloc.dart)


// ═══════════════════════════════════════════════════════════════════════
//  H. SHARED SCREENS (14 screens)
// ═══════════════════════════════════════════════════════════════════════

// ── H1. Cancellation Flow (3 screens) ──
//  #  Route                          File                                                           BLoC               Status
//  ── ──────────────────────────     ─────────────────────────────────────────────────────────────   ─────────────────  ──────
//  96  /cancellation-request          pages/shared/cancellation/cancellation_request.dart              CancellationBloc   🔲
//  97  /cancellation-grounds          pages/shared/cancellation/cancellation_grounds.dart              CancellationBloc   🔲
//  98  /cancellation-summary          pages/shared/cancellation/cancellation_summary.dart              CancellationBloc   🔲
//
//  BLoC:
//    🔲 pages/shared/cancellation/bloc/cancellation_bloc.dart  (+ event/state/bloc.dart)

// ── H2. Dispute Flow (4 screens) ──
//  99  /dispute-open                  pages/shared/dispute/dispute_open.dart                           DisputeBloc        🔲
// 100  /dispute-evidence              pages/shared/dispute/dispute_evidence.dart                       DisputeBloc        🔲
// 101  /dispute-status                pages/shared/dispute/dispute_status.dart                         DisputeBloc        🔲
// 102  /dispute-response              pages/shared/dispute/dispute_response.dart                       DisputeBloc        🔲
//
//  BLoC:
//    🔲 pages/shared/dispute/bloc/dispute_bloc.dart  (+ event/state/bloc.dart)

// ── H3. Chat (3 screens) ──
// 103  /chat-list                     pages/shared/chat/chat_list.dart                                 ChatBloc           🔲
// 104  /chat-conversation             pages/shared/chat/chat_conversation.dart                         ChatBloc           🔲
// 105  /chat-flagged                  pages/shared/chat/chat_flagged.dart                              —                  🔲
//
//  BLoC:
//    🔲 pages/shared/chat/bloc/chat_bloc.dart  (+ event/state/bloc.dart)

// ── H4. Notifications (2 screens) ──
// 106  /notifications                 pages/shared/notifications/notifications.dart                    NotificationsBloc  🔲
// 107  /notification-detail           pages/shared/notifications/notification_detail.dart              NotificationsBloc  🔲
//
//  BLoC:
//    🔲 pages/shared/notifications/bloc/notifications_bloc.dart  (+ event/state/bloc.dart)

// ── H5. Wallet / Transactions (2 screens) ──
// 108  /transaction-history           pages/shared/transactions/transaction_history.dart               TransactionsBloc   🔲
// 109  /transaction-detail            pages/shared/transactions/transaction_detail.dart                TransactionsBloc   🔲
//
//  BLoC:
//    🔲 pages/shared/transactions/bloc/transactions_bloc.dart  (+ event/state/bloc.dart)

// ── H6. Profile & Settings (2 screens) ──
// 110  /edit-profile                  pages/shared/profile/edit_profile.dart                           ProfileBloc        🔲
// 111  /settings                      pages/shared/settings/settings.dart                              SettingsBloc       🔲
//
//  BLoC:
//    🔲 pages/shared/profile/bloc/profile_bloc.dart   (+ event/state/bloc.dart)
//    🔲 pages/shared/settings/bloc/settings_bloc.dart (+ event/state/bloc.dart)


// ═══════════════════════════════════════════════════════════════════════
//  I. SHARED WIDGETS INVENTORY (common/widgets/)
// ═══════════════════════════════════════════════════════════════════════
//
//  File                                  Widget(s)                       Status
//  ────────────────────────────────────  ─────────────────────────────   ──────
//  app_button.dart                       AppButton, AppOutlineButton     ✅
//  app_text_field.dart                   AppTextField                    ✅
//  status_badge.dart                     StatusBadge                     ✅
//  empty_state_widget.dart               EmptyStateWidget                ✅
//  loading_overlay.dart                  LoadingOverlay                  ✅
//  job_card.dart                         JobCard                        🔲  reusable across client/artisan job lists
//  quote_summary_card.dart               QuoteSummaryCard                🔲  used in quote review, quote preview
//  escrow_progress_bar.dart              EscrowProgressBar               🔲  visual funding tracker
//  material_request_card.dart            MaterialRequestCard             🔲  used in artisan & supplier material lists
//  delivery_timeline.dart                DeliveryTimeline                🔲  multi-step delivery status widget
//  trust_score_badge.dart                TrustScoreBadge                 🔲  visual tier indicator (bronze→platinum)
//  review_card.dart                      ReviewCard                      🔲  star rating + comment card
//  chat_bubble.dart                      ChatBubble                      🔲  sent/received message bubble
//  notification_tile.dart                NotificationTile                🔲  icon + message + timestamp
//  confirmation_dialog.dart              ConfirmationDialog              🔲  reusable Yes/No bottom sheet
//  photo_picker_tile.dart                PhotoPickerTile                 🔲  camera/gallery image picker widget
//  section_header.dart                   SectionHeader                   🔲  title + optional "See all" action
//  bottom_nav_scaffold.dart              BottomNavScaffold               🔲  role-aware bottom nav bar shell
//  app_shimmer.dart                      AppShimmer                      🔲  skeleton loading placeholder


// ═══════════════════════════════════════════════════════════════════════
//  J. API LAYER INVENTORY (common/apis/)
// ═══════════════════════════════════════════════════════════════════════
//
//  File                    Endpoints                                          Status
//  ──────────────────────  ──────────────────────────────────────────────     ──────
//  auth_api.dart           register, verifyOtp, resendOtp, login,             ✅
//                           forgotPassword, resetPassword, refreshToken
//  verification_api.dart   submit, checkStatus, resubmit                      ✅
//  subscription_api.dart   checkStatus, purchase, renew                        ✅
//  jobs_api.dart           getCategories, createJob, getJob, getActiveJobs,   ✅
//                           getJobHistory, respondToMatch, submitInspection,
//                           submitCompletionProof, confirmCompletion
//  quote_api.dart          submitQuote, getQuote, approveQuote, rejectQuote   ✅
//  escrow_api.dart         getEscrow, fundEscrow, getTransactions             ✅
//  materials_api.dart      createRequest, getRequest, submitSupplierQuote,    ✅
//                           selectSupplier, markDelivered, confirmDelivery
//  dispute_api.dart        openDispute, getDispute, submitEvidence,           ✅
//                           requestCancellation
//  profile_api.dart        getProfile, updateProfile, getTransactions,        ✅
//                           getReviews, submitReview, getTrustScore
//  general_api.dart        getNotifications, markNotificationRead,            ✅
//                           getChatThreads, getChatMessages, sendMessage,
//                           getFavorites, toggleFavorite, getSavedLocations,
//                           saveLocation, deleteLocation
//  warranty_api.dart       getWarranties, getWarranty, claimWarranty          🔲
//  catalog_api.dart        getProducts, addProduct, updateProduct,            🔲
//                           deleteProduct


// ═══════════════════════════════════════════════════════════════════════
//  K. ENTITY / MODEL INVENTORY (common/entities/)
// ═══════════════════════════════════════════════════════════════════════
//
//  File                     Classes                                          Status
//  ───────────────────────  ──────────────────────────────────────────────   ──────
//  user.dart                User                                             ✅
//  artisan_profile.dart     ArtisanProfile                                   ✅
//  supplier_profile.dart    SupplierProfile                                  ✅
//  job.dart                 Job, JobCategory, JobSubcategory                 ✅
//  quote.dart               Quote, QuoteItem                                 ✅
//  escrow.dart              Escrow                                           ✅
//  material.dart            MaterialRequest, MaterialRequestItem,            ✅
//                            SupplierOrder, DeliveryProof
//  dispute.dart             Dispute, DisputeEvidence, Cancellation           ✅
//  general.dart             InspectionReport, CompletionProof, Warranty,     ✅
//                            Review, ChatThread, ChatMessage,
//                            AppNotification, SavedLocation,
//                            FavoriteArtisan, Transaction
//  product.dart             Product, ProductVariant                           🔲  (supplier catalog)


// ═══════════════════════════════════════════════════════════════════════
//  L. ENUM INVENTORY (common/enums/)
// ═══════════════════════════════════════════════════════════════════════
//
//  File                     Enums                                            Status
//  ───────────────────────  ──────────────────────────────────────────────   ──────
//  user_enums.dart          UserRole, VerificationStatus,                    ✅
//                            SubscriptionStatus
//  job_enums.dart           JobType, JobStatus, ScopeClassification,         ✅
//                            JobMatchStatus
//  quote_enums.dart         QuoteStatus                                      ✅
//  escrow_enums.dart        EscrowStatus, EscrowTransactionType,             ✅
//                            TransactionType
//  material_enums.dart      MaterialRequestStatus, SupplierOrderStatus       ✅
//  dispute_enums.dart       DisputeStatus, CancelledBy,                      ✅
//                            CancellationOutcome, ArtisanCancellationGround
//  general_enums.dart       WarrantyStatus, TrustTier, NotificationType      ✅


// ═══════════════════════════════════════════════════════════════════════
//  M. CORE / INFRASTRUCTURE INVENTORY
// ═══════════════════════════════════════════════════════════════════════
//
//  File                                  Purpose                             Status
//  ────────────────────────────────────  ─────────────────────────────────   ──────
//  global.dart                           Global.init(), StorageService ref   ✅
//  common/service/storage_service.dart   SharedPrefs wrapper                 ✅
//  common/utils/http_util.dart           Dio singleton + 401 interceptor    ✅
//  common/values/colors.dart             AppColors                           ✅
//  common/values/constant.dart           AppConstants                        ✅
//  common/routes/names.dart              AppRoutes path constants            ✅
//  common/routes/pages.dart              onGenerateRoute + role gate         ✅
//  common/routes/bloc_observer.dart      AppBlocObserver                     ✅
//  common/routes/routes.dart             barrel export                       ✅
//  common/enums/enums.dart               barrel export                       ✅
//  common/entities/entities.dart          barrel export                       ✅
//  common/apis/apis.dart                  barrel export                       ✅
//  common/widgets/widgets.dart            barrel export                       ✅


// ═══════════════════════════════════════════════════════════════════════
//  SUMMARY COUNTS
// ═══════════════════════════════════════════════════════════════════════
//
//  Category              ✅ Done    🔲 TODO    Total
//  ────────────────────  ────────   ────────   ─────
//  Screens               17          94        111
//  BLoC modules           7          28         35
//  API files             10           2         12
//  Entities               9           1         10
//  Enums                  7           0          7
//  Shared Widgets         5          14         19
//  Core/Infra            13           0         13
//  ────────────────────  ────────   ────────   ─────
//  TOTAL FILES           68         139        207
//
//  (Each BLoC module = 4 files: bloc.dart, event.dart, state.dart, barrel)
//  (BLoC TODO file count: 28 modules × 4 = 112 BLoC files)
//  (Total new files to generate: 94 screens + 112 BLoC + 14 widgets + 2 APIs + 1 entity = 223)
