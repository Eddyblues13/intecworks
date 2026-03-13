import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/enums/enums.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/global.dart';

// ── Feature page imports (placeholder screens for now) ──
import 'package:intecworks/pages/onboarding/welcome.dart';
import 'package:intecworks/pages/onboarding/bloc/onboarding_bloc.dart';
import 'package:intecworks/pages/auth/role_selection.dart';
import 'package:intecworks/pages/auth/register.dart';
import 'package:intecworks/pages/auth/bloc/auth_bloc.dart';
import 'package:intecworks/pages/auth/otp_verification.dart';
import 'package:intecworks/pages/auth/login.dart';
import 'package:intecworks/pages/auth/forgot_password.dart';
import 'package:intecworks/pages/auth/reset_password.dart';
import 'package:intecworks/pages/verification/verification_upload.dart';
import 'package:intecworks/pages/verification/verification_pending.dart';
import 'package:intecworks/pages/verification/verification_rejected.dart';
import 'package:intecworks/pages/verification/verification_approved.dart';
import 'package:intecworks/pages/verification/bloc/verification_bloc.dart';
import 'package:intecworks/pages/subscription/subscription_required.dart';
import 'package:intecworks/pages/subscription/subscription_expired.dart';
import 'package:intecworks/pages/subscription/bloc/subscription_bloc.dart';
import 'package:intecworks/pages/account/account_suspended.dart';
import 'package:intecworks/pages/client/home/client_home.dart';
import 'package:intecworks/pages/client/home/bloc/client_home_bloc.dart';
import 'package:intecworks/pages/artisan/home/artisan_home.dart';
import 'package:intecworks/pages/artisan/home/bloc/artisan_home_bloc.dart';
import 'package:intecworks/pages/artisan/jobs/incoming_job_list.dart';
import 'package:intecworks/pages/artisan/jobs/incoming_job_detail.dart';
import 'package:intecworks/pages/artisan/jobs/active_job_list.dart';
import 'package:intecworks/pages/artisan/jobs/active_job_detail.dart';
import 'package:intecworks/pages/artisan/jobs/bloc/incoming_jobs_bloc.dart';
import 'package:intecworks/pages/artisan/jobs/bloc/active_jobs_bloc.dart';
import 'package:intecworks/pages/artisan/inspection/inspection_form.dart';
import 'package:intecworks/pages/artisan/inspection/bloc/inspection_bloc.dart';
import 'package:intecworks/pages/artisan/scope/scope_classification.dart';
import 'package:intecworks/pages/artisan/scope/project_referral_form.dart';
import 'package:intecworks/pages/artisan/scope/bloc/scope_bloc.dart';
import 'package:intecworks/pages/artisan/quote/quote_create.dart';
import 'package:intecworks/pages/artisan/quote/quote_preview.dart';
import 'package:intecworks/pages/artisan/quote/quote_submitted.dart';
import 'package:intecworks/pages/artisan/quote/bloc/quote_create_bloc.dart';
import 'package:intecworks/pages/artisan/materials/material_request_form.dart';
import 'package:intecworks/pages/artisan/materials/material_request_status.dart';
import 'package:intecworks/pages/artisan/materials/bloc/material_request_bloc.dart';
import 'package:intecworks/pages/artisan/execution/work_execution.dart';
import 'package:intecworks/pages/artisan/execution/bloc/work_execution_bloc.dart';
import 'package:intecworks/pages/artisan/completion/completion_proof_upload.dart';
import 'package:intecworks/pages/artisan/completion/work_completed.dart';
import 'package:intecworks/pages/artisan/completion/bloc/completion_bloc.dart';
import 'package:intecworks/pages/artisan/earnings/earnings_page.dart';
import 'package:intecworks/pages/artisan/earnings/bloc/earnings_bloc.dart';
import 'package:intecworks/pages/artisan/profile/artisan_profile_page.dart';
import 'package:intecworks/pages/artisan/profile/trust_score_page.dart';
import 'package:intecworks/pages/artisan/profile/bloc/artisan_profile_bloc.dart';
import 'package:intecworks/pages/supplier/home/supplier_home.dart';
import 'package:intecworks/pages/supplier/home/bloc/supplier_home_bloc.dart';

// ── Chat feature imports ──
import 'package:intecworks/pages/chat/chat_list_page.dart';
import 'package:intecworks/pages/chat/chat_conversation_page.dart';
import 'package:intecworks/pages/chat/bloc/chat_list_bloc.dart';
import 'package:intecworks/pages/chat/bloc/chat_conversation_bloc.dart';

// ── Client feature imports ──
import 'package:intecworks/pages/client/post_job/post_job_page.dart';
import 'package:intecworks/pages/client/post_job/bloc/post_job_bloc.dart';
import 'package:intecworks/pages/client/browse_artisans/browse_artisans_page.dart';
import 'package:intecworks/pages/client/browse_artisans/bloc/browse_artisans_bloc.dart';
import 'package:intecworks/pages/client/browse_artisans/artisan_public_profile_page.dart';
import 'package:intecworks/pages/client/job_list/client_job_list_page.dart';
import 'package:intecworks/pages/client/job_list/bloc/client_job_list_bloc.dart';
import 'package:intecworks/pages/client/job_requests/job_applicants_page.dart';
import 'package:intecworks/pages/client/job_requests/bloc/job_applicants_bloc.dart';
import 'package:intecworks/pages/client/active_jobs/client_active_jobs_page.dart';
import 'package:intecworks/pages/client/active_jobs/bloc/client_active_jobs_bloc.dart';
import 'package:intecworks/pages/client/active_jobs/client_job_detail_page.dart';
import 'package:intecworks/pages/client/completed_jobs/completed_jobs_page.dart';
import 'package:intecworks/pages/client/completed_jobs/bloc/completed_jobs_bloc.dart';
import 'package:intecworks/pages/client/completed_jobs/review_artisan_page.dart';
import 'package:intecworks/pages/client/quotes/quote_review_page.dart';
import 'package:intecworks/pages/client/payments/client_payments_page.dart';
import 'package:intecworks/pages/client/payments/bloc/client_payments_bloc.dart';
import 'package:intecworks/pages/client/payments/client_payment_detail_page.dart';
import 'package:intecworks/pages/client/profile/client_profile_page.dart';
import 'package:intecworks/pages/client/profile/bloc/client_profile_bloc.dart';
import 'package:intecworks/pages/client/profile/client_change_password_page.dart';

class AppPages {
  AppPages._();

  /// Master list of all BLoC providers needed at the app root level.
  /// Only cross-cutting BLoCs go here; feature BLoCs are scoped to routes.
  static List<BlocProvider> globalBlocProviders(BuildContext context) {
    return [BlocProvider<AuthBloc>(create: (_) => AuthBloc())];
  }

  /// The main route generator.
  /// Handles role-based gate logic, verification redirects, and
  /// subscription checks before building the target page.
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // ── Gate: determine where to send user on initial launch ──
    if (settings.name == AppRoutes.splash) {
      return _handleSplashRedirect(settings);
    }

    // ── Build the requested route ──
    switch (settings.name) {
      // ── Onboarding ──
      case AppRoutes.welcome:
        return _page(
          settings,
          BlocProvider(
            create: (_) => OnboardingBloc(),
            child: const WelcomePage(),
          ),
        );

      // ── Auth ──
      case AppRoutes.roleSelection:
        return _page(settings, const RoleSelectionPage());
      case AppRoutes.register:
        return _page(
          settings,
          BlocProvider(create: (_) => AuthBloc(), child: const RegisterPage()),
        );
      case AppRoutes.otpVerification:
        return _page(
          settings,
          BlocProvider(
            create: (_) => AuthBloc(),
            child: OtpVerificationPage(args: settings.arguments),
          ),
        );
      case AppRoutes.login:
        return _page(
          settings,
          BlocProvider(create: (_) => AuthBloc(), child: const LoginPage()),
        );
      case AppRoutes.forgotPassword:
        return _page(
          settings,
          BlocProvider(
            create: (_) => AuthBloc(),
            child: const ForgotPasswordPage(),
          ),
        );
      case AppRoutes.resetPassword:
        return _page(
          settings,
          BlocProvider(
            create: (_) => AuthBloc(),
            child: ResetPasswordPage(args: settings.arguments),
          ),
        );

      // ── Verification ──
      case AppRoutes.verificationUpload:
        return _page(
          settings,
          BlocProvider(
            create: (_) => VerificationBloc(),
            child: const VerificationUploadPage(),
          ),
        );
      case AppRoutes.verificationPending:
        return _page(settings, const VerificationPendingPage());
      case AppRoutes.verificationRejected:
        return _page(
          settings,
          BlocProvider(
            create: (_) => VerificationBloc(),
            child: const VerificationRejectedPage(),
          ),
        );
      case AppRoutes.verificationApproved:
        return _page(settings, const VerificationApprovedPage());

      // ── Subscription (Supplier) ──
      case AppRoutes.subscriptionRequired:
        return _page(
          settings,
          BlocProvider(
            create: (_) => SubscriptionBloc(),
            child: const SubscriptionRequiredPage(),
          ),
        );
      case AppRoutes.subscriptionExpired:
        return _page(
          settings,
          BlocProvider(
            create: (_) => SubscriptionBloc(),
            child: const SubscriptionExpiredPage(),
          ),
        );

      // ── Account Status ──
      case AppRoutes.accountSuspended:
        return _page(settings, const AccountSuspendedPage());

      // ── Client Home ──
      case AppRoutes.clientHome:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ClientHomeBloc(),
            child: const ClientHomePage(),
          ),
        );

      // ── Post Job ──
      case AppRoutes.postJob:
        return _page(
          settings,
          BlocProvider(
            create: (_) => PostJobBloc(),
            child: const PostJobPage(),
          ),
        );

      // ── Browse Artisans ──
      case AppRoutes.browseArtisans:
        return _page(
          settings,
          BlocProvider(
            create: (_) => BrowseArtisansBloc(),
            child: const BrowseArtisansPage(),
          ),
        );

      // ── Artisan Public Profile ──
      case AppRoutes.artisanPublicProfile:
        final artisan = settings.arguments as PublicArtisan;
        return _page(settings, ArtisanPublicProfilePage(artisan: artisan));

      // ── Client Job List (all jobs) ──
      case AppRoutes.jobList:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ClientJobListBloc(),
            child: const ClientJobListPage(),
          ),
        );

      // ── Client Job Detail ──
      case AppRoutes.clientJobDetail:
        final job = settings.arguments as Job;
        return _page(settings, ClientJobDetailPage(job: job));

      // ── Job Applicants ──
      case AppRoutes.clientJobApplicants:
        final job = settings.arguments as Job;
        return _page(
          settings,
          BlocProvider(
            create: (_) => JobApplicantsBloc(),
            child: JobApplicantsPage(job: job),
          ),
        );

      // ── Client Active Jobs ──
      case AppRoutes.clientActiveJobs:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ClientActiveJobsBloc(),
            child: const ClientActiveJobsPage(),
          ),
        );

      // ── Client Completed Jobs ──
      case AppRoutes.clientCompletedJobs:
        return _page(
          settings,
          BlocProvider(
            create: (_) => CompletedJobsBloc(),
            child: const CompletedJobsPage(),
          ),
        );

      // ── Review Artisan ──
      case AppRoutes.reviewArtisan:
        final job = settings.arguments as Job;
        return _page(settings, ReviewArtisanPage(job: job));

      // ── Quote Review ──
      case AppRoutes.quoteReview:
        final job = settings.arguments as Job;
        return _page(settings, QuoteReviewPage(job: job));

      // ── Client Payments ──
      case AppRoutes.clientPayments:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ClientPaymentsBloc(),
            child: const ClientPaymentsPage(),
          ),
        );

      // ── Client Payment Detail ──
      case AppRoutes.clientPaymentDetail:
        final payment = settings.arguments as PaymentRecord;
        return _page(settings, ClientPaymentDetailPage(payment: payment));

      // ── Client Profile ──
      case AppRoutes.clientProfile:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ClientProfileBloc(),
            child: const ClientProfilePage(),
          ),
        );

      // ── Client Change Password ──
      case AppRoutes.clientChangePassword:
        return _page(settings, const ClientChangePasswordPage());

      // ── Artisan Home ──
      case AppRoutes.artisanHome:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ArtisanHomeBloc(),
            child: const ArtisanHomePage(),
          ),
        );

      // ── Incoming Jobs ──
      case AppRoutes.incomingJobList:
        return _page(
          settings,
          BlocProvider(
            create: (_) => IncomingJobsBloc(),
            child: const IncomingJobListPage(),
          ),
        );
      case AppRoutes.incomingJobDetail:
        final job = settings.arguments as Job;
        return _page(settings, IncomingJobDetailPage(job: job));

      // ── Active Jobs ──
      case AppRoutes.activeJobList:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ActiveJobsBloc(),
            child: const ActiveJobListPage(),
          ),
        );
      case AppRoutes.activeJobDetail:
        final job = settings.arguments as Job;
        return _page(settings, ActiveJobDetailPage(job: job));

      // ── Inspection ──
      case AppRoutes.inspectionForm:
        final job = settings.arguments as Job;
        return _page(
          settings,
          BlocProvider(
            create: (_) => InspectionBloc(),
            child: InspectionFormPage(job: job),
          ),
        );

      // ── Scope Classification ──
      case AppRoutes.scopeClassification:
        final job = settings.arguments as Job;
        return _page(
          settings,
          BlocProvider(
            create: (_) => ScopeBloc(),
            child: ScopeClassificationPage(job: job),
          ),
        );
      case AppRoutes.projectReferralForm:
        final jobId = settings.arguments as int;
        return _page(settings, ProjectReferralFormPage(jobId: jobId));

      // ── Quotes ──
      case AppRoutes.quoteCreate:
        final job = settings.arguments as Job;
        return _page(
          settings,
          BlocProvider(
            create: (_) => QuoteCreateBloc(),
            child: QuoteCreatePage(job: job),
          ),
        );
      case AppRoutes.quotePreview:
        final quote = settings.arguments as Quote;
        return _page(settings, QuotePreviewPage(quote: quote));
      case AppRoutes.quoteSubmitted:
        final job = settings.arguments as Job?;
        return _page(settings, QuoteSubmittedPage(job: job));

      // ── Materials ──
      case AppRoutes.materialRequestForm:
        final job = settings.arguments as Job;
        return _page(
          settings,
          BlocProvider(
            create: (_) => MaterialRequestBloc(),
            child: MaterialRequestFormPage(job: job),
          ),
        );
      case AppRoutes.materialRequestStatus:
        final job = settings.arguments as Job?;
        return _page(settings, MaterialRequestStatusPage(job: job));

      // ── Work Execution ──
      case AppRoutes.workExecution:
        final job = settings.arguments as Job;
        return _page(
          settings,
          BlocProvider(
            create: (_) => WorkExecutionBloc(),
            child: WorkExecutionPage(job: job),
          ),
        );

      // ── Completion ──
      case AppRoutes.completionProofUpload:
        final job = settings.arguments as Job;
        return _page(
          settings,
          BlocProvider(
            create: (_) => CompletionBloc(),
            child: CompletionProofUploadPage(job: job),
          ),
        );
      case AppRoutes.workCompleted:
        final job = settings.arguments as Job?;
        return _page(settings, WorkCompletedPage(job: job));

      // ── Earnings ──
      case AppRoutes.earningsArtisan:
        return _page(
          settings,
          BlocProvider(
            create: (_) => EarningsBloc(),
            child: const EarningsPage(),
          ),
        );

      // ── Artisan Profile ──
      case AppRoutes.artisanProfile:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ArtisanProfileBloc(),
            child: const ArtisanProfilePage(),
          ),
        );
      case AppRoutes.trustScore:
        return _page(settings, const TrustScorePage());

      // ── Chat (shared between artisan + client) ──
      case AppRoutes.chatList:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ChatListBloc(),
            child: const ChatListPage(),
          ),
        );
      case AppRoutes.chatConversation:
        final thread = settings.arguments as ChatThread;
        return _page(
          settings,
          BlocProvider(
            create: (_) => ChatConversationBloc(),
            child: ChatConversationPage(thread: thread),
          ),
        );

      // ── Supplier Home ──
      case AppRoutes.supplierHome:
        return _page(
          settings,
          BlocProvider(
            create: (_) => SupplierHomeBloc(),
            child: const SupplierHomePage(),
          ),
        );

      // ── Fallback ──
      default:
        return _page(
          settings,
          Scaffold(
            body: Center(child: Text('Route not found: ${settings.name}')),
          ),
        );
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  //  ROLE-BASED NAVIGATION GATE
  // ═══════════════════════════════════════════════════════════════════

  /// Determines the correct initial screen based on:
  ///  1. First-time device open → Welcome
  ///  2. Not logged in → Login
  ///  3. Logged in → role + verification + subscription gates
  static MaterialPageRoute _handleSplashRedirect(RouteSettings settings) {
    final storage = Global.storageService;
    final firstOpen = storage.getDeviceFirstOpen();

    // ── First time ever ──
    if (!firstOpen) {
      return _page(
        settings,
        BlocProvider(
          create: (_) => OnboardingBloc(),
          child: const WelcomePage(),
        ),
      );
    }

    // ── Not logged in ──
    if (!storage.getIsLoggedIn()) {
      return _page(
        settings,
        BlocProvider(create: (_) => AuthBloc(), child: const LoginPage()),
      );
    }

    // ── Logged in: resolve by role + status ──
    final user = storage.getUserProfile();
    final role = storage.getUserRole() ?? user?.role;

    if (user == null || role == null) {
      // Corrupted state — force login
      return _page(
        settings,
        BlocProvider(create: (_) => AuthBloc(), child: const LoginPage()),
      );
    }

    return _resolveHomeByRoleAndStatus(settings, role, user.accountStatus);
  }

  /// Given a role and verification status, return the correct home or
  /// gate screen.
  static MaterialPageRoute _resolveHomeByRoleAndStatus(
    RouteSettings settings,
    UserRole role,
    VerificationStatus status,
  ) {
    // ── Suspended — universal block ──
    if (status == VerificationStatus.suspended) {
      return _page(settings, const AccountSuspendedPage());
    }

    switch (role) {
      case UserRole.client:
        // Clients have no verification gate
        return _page(
          settings,
          BlocProvider(
            create: (_) => ClientHomeBloc(),
            child: const ClientHomePage(),
          ),
        );

      case UserRole.artisan:
        return _artisanGate(settings, status);

      case UserRole.supplier:
        return _supplierGate(settings, status);
    }
  }

  /// Artisan verification gate.
  static MaterialPageRoute _artisanGate(
    RouteSettings settings,
    VerificationStatus status,
  ) {
    switch (status) {
      case VerificationStatus.draft:
      case VerificationStatus.otpPending:
      case VerificationStatus.verificationPending:
        return _page(
          settings,
          BlocProvider(
            create: (_) => VerificationBloc(),
            child: const VerificationUploadPage(),
          ),
        );
      case VerificationStatus.verificationUnderReview:
        return _page(settings, const VerificationPendingPage());
      case VerificationStatus.rejected:
        return _page(
          settings,
          BlocProvider(
            create: (_) => VerificationBloc(),
            child: const VerificationRejectedPage(),
          ),
        );
      case VerificationStatus.approved:
      case VerificationStatus.active:
        return _page(
          settings,
          BlocProvider(
            create: (_) => ArtisanHomeBloc(),
            child: const ArtisanHomePage(),
          ),
        );
      default:
        return _page(
          settings,
          BlocProvider(
            create: (_) => VerificationBloc(),
            child: const VerificationUploadPage(),
          ),
        );
    }
  }

  /// Supplier verification + subscription gate.
  static MaterialPageRoute _supplierGate(
    RouteSettings settings,
    VerificationStatus status,
  ) {
    switch (status) {
      case VerificationStatus.draft:
      case VerificationStatus.otpPending:
      case VerificationStatus.verificationPending:
        return _page(
          settings,
          BlocProvider(
            create: (_) => VerificationBloc(),
            child: const VerificationUploadPage(),
          ),
        );
      case VerificationStatus.verificationUnderReview:
        return _page(settings, const VerificationPendingPage());
      case VerificationStatus.rejected:
        return _page(
          settings,
          BlocProvider(
            create: (_) => VerificationBloc(),
            child: const VerificationRejectedPage(),
          ),
        );
      case VerificationStatus.approved:
      case VerificationStatus.subscriptionRequired:
        return _page(
          settings,
          BlocProvider(
            create: (_) => SubscriptionBloc(),
            child: const SubscriptionRequiredPage(),
          ),
        );
      case VerificationStatus.active:
        return _page(
          settings,
          BlocProvider(
            create: (_) => SupplierHomeBloc(),
            child: const SupplierHomePage(),
          ),
        );
      default:
        return _page(
          settings,
          BlocProvider(
            create: (_) => VerificationBloc(),
            child: const VerificationUploadPage(),
          ),
        );
    }
  }

  // ── Helper ──

  static MaterialPageRoute _page(RouteSettings settings, Widget child) {
    return MaterialPageRoute(builder: (_) => child, settings: settings);
  }
}
