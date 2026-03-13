// ── Dispute API ──
import 'package:intecworks/common/utils/http_util.dart';

class DisputeAPI {
  DisputeAPI._();

  /// Open a dispute.
  static Future<Map<String, dynamic>> openDispute(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().post('disputes', data: data);
    return response ?? {};
  }

  /// Get dispute details.
  static Future<Map<String, dynamic>> getDispute(String disputeId) async {
    final response = await HttpUtil().get('disputes/$disputeId');
    return response ?? {};
  }

  /// Submit evidence for a dispute.
  static Future<Map<String, dynamic>> submitEvidence({
    required String disputeId,
    required Map<String, dynamic> evidence,
  }) async {
    final response = await HttpUtil().post(
      'disputes/$disputeId/evidence',
      data: evidence,
    );
    return response ?? {};
  }

  /// Request cancellation.
  static Future<Map<String, dynamic>> requestCancellation(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().post('cancellations', data: data);
    return response ?? {};
  }
}
