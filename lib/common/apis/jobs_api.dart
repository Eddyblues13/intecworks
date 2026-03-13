// ── Jobs API ──
import 'package:intecworks/common/utils/http_util.dart';

class JobsAPI {
  JobsAPI._();

  /// Fetch service categories.
  static Future<List<dynamic>> getCategories() async {
    final response = await HttpUtil().get('jobs/categories');
    return (response as List?) ?? [];
  }

  /// Create a new job (client).
  static Future<Map<String, dynamic>> createJob(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().post('jobs', data: data);
    return response ?? {};
  }

  /// Get job details.
  static Future<Map<String, dynamic>> getJob(String jobId) async {
    final response = await HttpUtil().get('jobs/$jobId');
    return response ?? {};
  }

  /// Get active jobs for current user.
  static Future<List<dynamic>> getActiveJobs() async {
    final response = await HttpUtil().get('jobs/active');
    return (response as List?) ?? [];
  }

  /// Get job history.
  static Future<List<dynamic>> getJobHistory({int page = 1}) async {
    final response = await HttpUtil().get(
      'jobs/history',
      queryParameters: {'page': page},
    );
    return (response as List?) ?? [];
  }

  /// Artisan: respond to job match.
  static Future<Map<String, dynamic>> respondToMatch({
    required String jobId,
    required bool accepted,
  }) async {
    final response = await HttpUtil().post(
      'jobs/$jobId/match-response',
      data: {'accepted': accepted},
    );
    return response ?? {};
  }

  /// Artisan: submit inspection report.
  static Future<Map<String, dynamic>> submitInspection({
    required String jobId,
    required Map<String, dynamic> report,
  }) async {
    final response = await HttpUtil().post(
      'jobs/$jobId/inspection',
      data: report,
    );
    return response ?? {};
  }

  /// Artisan: submit completion proof.
  static Future<Map<String, dynamic>> submitCompletionProof({
    required String jobId,
    required Map<String, dynamic> proof,
  }) async {
    final response = await HttpUtil().post(
      'jobs/$jobId/completion-proof',
      data: proof,
    );
    return response ?? {};
  }

  /// Client: confirm job completion.
  static Future<Map<String, dynamic>> confirmCompletion(String jobId) async {
    final response = await HttpUtil().post('jobs/$jobId/confirm');
    return response ?? {};
  }
}
