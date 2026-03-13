// ── Client API ──
// All client-specific endpoints consolidated.
import 'package:intecworks/common/utils/http_util.dart';

class ClientAPI {
  ClientAPI._();

  // ═══════════════════════════════════════════════════════
  //  DASHBOARD
  // ═══════════════════════════════════════════════════════

  /// Fetch dashboard summary: stats, recent jobs, recommended artisans.
  static Future<Map<String, dynamic>> getDashboard() async {
    final response = await HttpUtil().get('client/dashboard');
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  CATEGORIES
  // ═══════════════════════════════════════════════════════

  /// Fetch all service categories.
  static Future<List<dynamic>> getCategories() async {
    final response = await HttpUtil().get('categories');
    return (response is List) ? response : [];
  }

  /// Fetch subcategories for a given category.
  static Future<List<dynamic>> getSubcategories(String categoryId) async {
    final response = await HttpUtil().get(
      'categories/$categoryId/subcategories',
    );
    return (response is List) ? response : [];
  }

  // ═══════════════════════════════════════════════════════
  //  POST JOB
  // ═══════════════════════════════════════════════════════

  /// Create a new job request.
  static Future<Map<String, dynamic>> createJob({
    required Map<String, dynamic> data,
  }) async {
    final response = await HttpUtil().post('client/jobs', data: data);
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  BROWSE ARTISANS
  // ═══════════════════════════════════════════════════════

  /// Search/browse artisans with filters.
  static Future<List<dynamic>> browseArtisans({
    String? categoryId,
    double? minRating,
    double? maxDistance,
    double? maxPrice,
    bool? availableOnly,
    int page = 1,
  }) async {
    final query = <String, dynamic>{'page': page};
    if (categoryId != null) query['categoryId'] = categoryId;
    if (minRating != null) query['minRating'] = minRating;
    if (maxDistance != null) query['maxDistance'] = maxDistance;
    if (maxPrice != null) query['maxPrice'] = maxPrice;
    if (availableOnly == true) query['available'] = true;
    final response = await HttpUtil().get(
      'client/artisans',
      queryParameters: query,
    );
    return (response is List) ? response : [];
  }

  /// Get public artisan profile.
  static Future<Map<String, dynamic>> getArtisanPublicProfile(
    String artisanId,
  ) async {
    final response = await HttpUtil().get('client/artisans/$artisanId');
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  JOBS — CLIENT VIEW
  // ═══════════════════════════════════════════════════════

  /// Fetch client's jobs with optional status filter.
  static Future<List<dynamic>> getMyJobs({String? status}) async {
    final query = <String, dynamic>{};
    if (status != null) query['status'] = status;
    final response = await HttpUtil().get(
      'client/jobs',
      queryParameters: query,
    );
    return (response is List) ? response : [];
  }

  /// Get single job detail (client view).
  static Future<Map<String, dynamic>> getJobDetail(String jobId) async {
    final response = await HttpUtil().get('client/jobs/$jobId');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Get applicants / matched artisans for a job.
  static Future<List<dynamic>> getJobApplicants(String jobId) async {
    final response = await HttpUtil().get('client/jobs/$jobId/applicants');
    return (response is List) ? response : [];
  }

  /// Accept an artisan for a job.
  static Future<Map<String, dynamic>> acceptArtisan({
    required String jobId,
    required String artisanId,
  }) async {
    final response = await HttpUtil().post(
      'client/jobs/$jobId/accept-artisan',
      data: {'artisanId': artisanId},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Reject an artisan for a job.
  static Future<Map<String, dynamic>> rejectArtisan({
    required String jobId,
    required String artisanId,
  }) async {
    final response = await HttpUtil().post(
      'client/jobs/$jobId/reject-artisan',
      data: {'artisanId': artisanId},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  QUOTES — CLIENT SIDE
  // ═══════════════════════════════════════════════════════

  /// Get quote for a job.
  static Future<Map<String, dynamic>> getJobQuote(String jobId) async {
    final response = await HttpUtil().get('client/jobs/$jobId/quote');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Approve a quote.
  static Future<Map<String, dynamic>> approveQuote(String quoteId) async {
    final response = await HttpUtil().post('client/quotes/$quoteId/approve');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Reject a quote.
  static Future<Map<String, dynamic>> rejectQuote({
    required String quoteId,
    String? reason,
  }) async {
    final response = await HttpUtil().post(
      'client/quotes/$quoteId/reject',
      data: {'reason': reason},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  JOB TRACKING — MILESTONES
  // ═══════════════════════════════════════════════════════

  /// Get job progress / milestones.
  static Future<Map<String, dynamic>> getJobProgress(String jobId) async {
    final response = await HttpUtil().get('client/jobs/$jobId/progress');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Approve work completion.
  static Future<Map<String, dynamic>> approveCompletion(String jobId) async {
    final response = await HttpUtil().post(
      'client/jobs/$jobId/approve-completion',
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Request revisions on completed work.
  static Future<Map<String, dynamic>> requestRevision({
    required String jobId,
    required String reason,
  }) async {
    final response = await HttpUtil().post(
      'client/jobs/$jobId/request-revision',
      data: {'reason': reason},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  REVIEWS & RATINGS
  // ═══════════════════════════════════════════════════════

  /// Submit a review for an artisan.
  static Future<Map<String, dynamic>> submitReview({
    required String jobId,
    required Map<String, dynamic> data,
  }) async {
    final response = await HttpUtil().post(
      'client/jobs/$jobId/review',
      data: data,
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  PAYMENTS
  // ═══════════════════════════════════════════════════════

  /// Get payment history.
  static Future<List<dynamic>> getPaymentHistory({int page = 1}) async {
    final response = await HttpUtil().get(
      'client/payments',
      queryParameters: {'page': page},
    );
    return (response is List) ? response : [];
  }

  /// Get single payment / invoice detail.
  static Future<Map<String, dynamic>> getPaymentDetail(String paymentId) async {
    final response = await HttpUtil().get('client/payments/$paymentId');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Initiate a payment for a job.
  static Future<Map<String, dynamic>> makePayment({
    required String jobId,
    required Map<String, dynamic> data,
  }) async {
    final response = await HttpUtil().post(
      'client/jobs/$jobId/pay',
      data: data,
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  PROFILE
  // ═══════════════════════════════════════════════════════

  /// Get client profile.
  static Future<Map<String, dynamic>> getProfile() async {
    final response = await HttpUtil().get('client/profile');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Update client profile.
  static Future<Map<String, dynamic>> updateProfile(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().put('client/profile', data: data);
    return response is Map<String, dynamic> ? response : {};
  }

  /// Change password.
  static Future<Map<String, dynamic>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await HttpUtil().post(
      'client/change-password',
      data: {'currentPassword': currentPassword, 'newPassword': newPassword},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Get hiring history.
  static Future<List<dynamic>> getHiringHistory({int page = 1}) async {
    final response = await HttpUtil().get(
      'client/hiring-history',
      queryParameters: {'page': page},
    );
    return (response is List) ? response : [];
  }
}
