// ── Artisan API ──
// All artisan-specific endpoints consolidated.
import 'package:intecworks/common/utils/http_util.dart';

class ArtisanAPI {
  ArtisanAPI._();

  // ═══════════════════════════════════════════════════════
  //  DASHBOARD
  // ═══════════════════════════════════════════════════════

  /// Fetch dashboard summary: profile, stats, nearby jobs, active jobs.
  static Future<Map<String, dynamic>> getDashboard() async {
    final response = await HttpUtil().get('artisan/dashboard');
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  JOBS — NEARBY / MATCHES
  // ═══════════════════════════════════════════════════════

  /// Fetch nearby available jobs.
  static Future<List<dynamic>> getNearbyJobs() async {
    final response = await HttpUtil().get('artisan/jobs/nearby');
    return (response is List) ? response : [];
  }

  /// Accept a job match.
  static Future<Map<String, dynamic>> acceptJob(String jobId) async {
    final response = await HttpUtil().post('artisan/jobs/$jobId/accept');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Decline a job match.
  static Future<Map<String, dynamic>> declineJob(String jobId) async {
    final response = await HttpUtil().post('artisan/jobs/$jobId/decline');
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  JOBS — ACTIVE / SCHEDULED
  // ═══════════════════════════════════════════════════════

  /// Fetch accepted/active jobs.
  static Future<List<dynamic>> getActiveJobs() async {
    final response = await HttpUtil().get('artisan/jobs/active');
    return (response is List) ? response : [];
  }

  /// Fetch scheduled jobs.
  static Future<List<dynamic>> getScheduledJobs() async {
    final response = await HttpUtil().get('artisan/jobs/scheduled');
    return (response is List) ? response : [];
  }

  /// Get single job detail (artisan view).
  static Future<Map<String, dynamic>> getJobDetail(String jobId) async {
    final response = await HttpUtil().get('artisan/jobs/$jobId');
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  INSPECTION
  // ═══════════════════════════════════════════════════════

  /// Submit inspection report.
  static Future<Map<String, dynamic>> submitInspection({
    required String jobId,
    required Map<String, dynamic> report,
  }) async {
    final response = await HttpUtil().post(
      'artisan/jobs/$jobId/inspection',
      data: report,
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  SCOPE CLASSIFICATION
  // ═══════════════════════════════════════════════════════

  /// Submit scope classification.
  static Future<Map<String, dynamic>> submitScopeClassification({
    required String jobId,
    required Map<String, dynamic> data,
  }) async {
    final response = await HttpUtil().post(
      'artisan/jobs/$jobId/scope',
      data: data,
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  QUOTES
  // ═══════════════════════════════════════════════════════

  /// Create / submit a quote.
  static Future<Map<String, dynamic>> submitQuote({
    required String jobId,
    required Map<String, dynamic> quoteData,
  }) async {
    final response = await HttpUtil().post(
      'artisan/jobs/$jobId/quote',
      data: quoteData,
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Get quote detail.
  static Future<Map<String, dynamic>> getQuoteDetail(String quoteId) async {
    final response = await HttpUtil().get('artisan/quotes/$quoteId');
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  MATERIALS
  // ═══════════════════════════════════════════════════════

  /// Submit a material request.
  static Future<Map<String, dynamic>> submitMaterialRequest({
    required String jobId,
    required Map<String, dynamic> data,
  }) async {
    final response = await HttpUtil().post(
      'artisan/jobs/$jobId/material-request',
      data: data,
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Get supplier quotes for a material request.
  static Future<List<dynamic>> getSupplierQuotes(String requestId) async {
    final response = await HttpUtil().get(
      'artisan/material-requests/$requestId/supplier-quotes',
    );
    return (response is List) ? response : [];
  }

  /// Select a supplier.
  static Future<Map<String, dynamic>> selectSupplier({
    required String requestId,
    required String supplierId,
  }) async {
    final response = await HttpUtil().post(
      'artisan/material-requests/$requestId/select-supplier',
      data: {'supplierId': supplierId},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Confirm material delivery.
  static Future<Map<String, dynamic>> confirmDelivery(String orderId) async {
    final response = await HttpUtil().post(
      'artisan/material-orders/$orderId/confirm-delivery',
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  JOB EXECUTION
  // ═══════════════════════════════════════════════════════

  /// Start work on a job.
  static Future<Map<String, dynamic>> startWork(String jobId) async {
    final response = await HttpUtil().post('artisan/jobs/$jobId/start-work');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Update job progress.
  static Future<Map<String, dynamic>> updateProgress({
    required String jobId,
    required Map<String, dynamic> data,
  }) async {
    final response = await HttpUtil().put(
      'artisan/jobs/$jobId/progress',
      data: data,
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  COMPLETION
  // ═══════════════════════════════════════════════════════

  /// Upload before photos.
  static Future<Map<String, dynamic>> uploadBeforePhotos({
    required String jobId,
    required List<String> imageUrls,
  }) async {
    final response = await HttpUtil().post(
      'artisan/jobs/$jobId/before-photos',
      data: {'images': imageUrls},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Upload after photos.
  static Future<Map<String, dynamic>> uploadAfterPhotos({
    required String jobId,
    required List<String> imageUrls,
  }) async {
    final response = await HttpUtil().post(
      'artisan/jobs/$jobId/after-photos',
      data: {'images': imageUrls},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Mark job as complete.
  static Future<Map<String, dynamic>> markComplete({
    required String jobId,
    String? notes,
  }) async {
    final response = await HttpUtil().post(
      'artisan/jobs/$jobId/complete',
      data: {'notes': notes},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  WALLET / EARNINGS
  // ═══════════════════════════════════════════════════════

  /// Get wallet summary.
  static Future<Map<String, dynamic>> getWallet() async {
    final response = await HttpUtil().get('artisan/wallet');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Get transaction history.
  static Future<List<dynamic>> getTransactions({int page = 1}) async {
    final response = await HttpUtil().get(
      'artisan/wallet/transactions',
      queryParameters: {'page': page},
    );
    return (response is List) ? response : [];
  }

  // ═══════════════════════════════════════════════════════
  //  PROFILE
  // ═══════════════════════════════════════════════════════

  /// Get artisan profile.
  static Future<Map<String, dynamic>> getProfile() async {
    final response = await HttpUtil().get('artisan/profile');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Update artisan profile.
  static Future<Map<String, dynamic>> updateProfile(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().put('artisan/profile', data: data);
    return response is Map<String, dynamic> ? response : {};
  }

  /// Get trust score details.
  static Future<Map<String, dynamic>> getTrustScore() async {
    final response = await HttpUtil().get('artisan/trust-score');
    return response is Map<String, dynamic> ? response : {};
  }
}
