/// All named route paths for the app.
/// Organized by module to match the product translation document.
class AppRoutes {
  AppRoutes._();

  // ── Onboarding & Auth ──
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String roleSelection = '/role-selection';
  static const String register = '/register';
  static const String otpVerification = '/otp-verification';
  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';

  // ── Verification (Artisan & Supplier) ──
  static const String verificationUpload = '/verification-upload';
  static const String verificationPending = '/verification-pending';
  static const String verificationRejected = '/verification-rejected';
  static const String verificationApproved = '/verification-approved';

  // ── Subscription (Supplier only) ──
  static const String subscriptionRequired = '/subscription-required';
  static const String subscriptionPayment = '/subscription-payment';
  static const String subscriptionActive = '/subscription-active';
  static const String subscriptionExpired = '/subscription-expired';

  // ── Account Status ──
  static const String accountSuspended = '/account-suspended';

  // ── Client Screens ──
  static const String clientHome = '/client-home';
  static const String jobCreateCategory = '/job-create-category';
  static const String jobCreateSubcategory = '/job-create-subcategory';
  static const String jobCreateDetails = '/job-create-details';
  static const String jobCreateReview = '/job-create-review';
  static const String jobCreateConfirm = '/job-create-confirm';
  static const String jobList = '/job-list';
  static const String jobDetail = '/job-detail';
  static const String jobTracking = '/job-tracking';
  static const String escrowFunding = '/escrow-funding';
  static const String escrowFundRemaining = '/escrow-fund-remaining';
  static const String escrowStatus = '/escrow-status';
  static const String quoteReview = '/quote-review';
  static const String quoteApproveReject = '/quote-approve-reject';
  static const String quoteExpired = '/quote-expired';
  static const String materialSupplierOptions = '/material-supplier-options';
  static const String materialApprove = '/material-approve';
  static const String materialDeliveryTracking = '/material-delivery-tracking';
  static const String deliveryConfirmation = '/delivery-confirmation';
  static const String workCompletionReview = '/work-completion-review';
  static const String reviewArtisan = '/review-artisan';
  static const String reviewSupplier = '/review-supplier';
  static const String warrantyList = '/warranty-list';
  static const String warrantyDetail = '/warranty-detail';
  static const String favoriteArtisans = '/favorite-artisans';
  static const String artisanPublicProfile = '/artisan-public-profile';
  static const String savedLocations = '/saved-locations';
  static const String addEditLocation = '/add-edit-location';
  static const String browseArtisans = '/browse-artisans';
  static const String postJob = '/post-job';
  static const String clientActiveJobs = '/client-active-jobs';
  static const String clientJobDetail = '/client-job-detail';
  static const String clientJobApplicants = '/client-job-applicants';
  static const String clientCompletedJobs = '/client-completed-jobs';
  static const String clientPayments = '/client-payments';
  static const String clientPaymentDetail = '/client-payment-detail';
  static const String clientProfile = '/client-profile';
  static const String clientChangePassword = '/client-change-password';

  // ── Artisan Screens ──
  static const String artisanHome = '/artisan-home';
  static const String incomingJobList = '/incoming-job-list';
  static const String incomingJobDetail = '/incoming-job-detail';
  static const String jobAccepted = '/job-accepted';
  static const String workloadDashboard = '/workload-dashboard';
  static const String workloadMaxReached = '/workload-max-reached';
  static const String inspectionForm = '/inspection-form';
  static const String scopeClassification = '/scope-classification';
  static const String projectReferralForm = '/project-referral-form';
  static const String projectReferralSubmitted = '/project-referral-submitted';
  static const String quoteCreate = '/quote-create';
  static const String quoteItemAdd = '/quote-item-add';
  static const String quotePreview = '/quote-preview';
  static const String quoteSubmitted = '/quote-submitted';
  static const String quoteUnderAdminReview = '/quote-under-admin-review';
  static const String quoteRejectedByAdmin = '/quote-rejected-by-admin';
  static const String quoteClientPending = '/quote-client-pending';
  static const String quoteApprovedByClient = '/quote-approved-by-client';
  static const String quoteRejectedByClient = '/quote-rejected-by-client';
  static const String materialRequestForm = '/material-request-form';
  static const String materialRequestStatus = '/material-request-status';
  static const String materialDeliveryConfirm = '/material-delivery-confirm';
  static const String workExecution = '/work-execution';
  static const String completionProofUpload = '/completion-proof-upload';
  static const String workCompleted = '/work-completed';
  static const String activeJobList = '/active-job-list';
  static const String activeJobDetail = '/active-job-detail';
  static const String artisanProfile = '/artisan-profile';
  static const String editArtisanProfile = '/edit-artisan-profile';
  static const String trustScore = '/trust-score';
  static const String earningsArtisan = '/earnings-artisan';
  static const String earningsDetail = '/earnings-detail';
  static const String payoutHistory = '/payout-history';

  // ── Supplier Screens ──
  static const String supplierHome = '/supplier-home';
  static const String incomingMaterialRequests = '/incoming-material-requests';
  static const String materialRequestDetail = '/material-request-detail';
  static const String supplierQuoteCreate = '/supplier-quote-create';
  static const String supplierQuoteSubmitted = '/supplier-quote-submitted';
  static const String supplierOrderList = '/supplier-order-list';
  static const String supplierOrderDetail = '/supplier-order-detail';
  static const String orderAwaitingFunding = '/order-awaiting-funding';
  static const String activeOrder = '/active-order';
  static const String deliveryPrep = '/delivery-prep';
  static const String deliveryProofUpload = '/delivery-proof-upload';
  static const String deliveryAwaitingConfirm = '/delivery-awaiting-confirm';
  static const String orderCompleted = '/order-completed';
  static const String orderCancelled = '/order-cancelled';
  static const String supplierProfile = '/supplier-profile';
  static const String editSupplierProfile = '/edit-supplier-profile';
  static const String productCatalog = '/product-catalog';
  static const String addEditProduct = '/add-edit-product';
  static const String complianceScore = '/compliance-score';
  static const String earningsSupplier = '/earnings-supplier';

  // ── Shared Screens ──
  static const String cancellationRequest = '/cancellation-request';
  static const String cancellationGrounds = '/cancellation-grounds';
  static const String cancellationSummary = '/cancellation-summary';
  static const String disputeOpen = '/dispute-open';
  static const String disputeEvidence = '/dispute-evidence';
  static const String disputeStatus = '/dispute-status';
  static const String disputeResponse = '/dispute-response';
  static const String chatList = '/chat-list';
  static const String chatConversation = '/chat-conversation';
  static const String chatFlagged = '/chat-flagged';
  static const String notifications = '/notifications';
  static const String notificationDetail = '/notification-detail';
  static const String transactionHistory = '/transaction-history';
  static const String transactionDetail = '/transaction-detail';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
}
