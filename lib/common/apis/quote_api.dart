// ── Quote API ──
import 'package:intecworks/common/utils/http_util.dart';

class QuoteAPI {
  QuoteAPI._();

  /// Artisan: submit a quote for a job.
  static Future<Map<String, dynamic>> submitQuote({
    required String jobId,
    required Map<String, dynamic> quoteData,
  }) async {
    final response = await HttpUtil().post(
      'quotes/submit',
      data: {'jobId': jobId, ...quoteData},
    );
    return response ?? {};
  }

  /// Get quote details.
  static Future<Map<String, dynamic>> getQuote(String quoteId) async {
    final response = await HttpUtil().get('quotes/$quoteId');
    return response ?? {};
  }

  /// Client: approve a quote.
  static Future<Map<String, dynamic>> approveQuote(String quoteId) async {
    final response = await HttpUtil().post('quotes/$quoteId/approve');
    return response ?? {};
  }

  /// Client: reject a quote.
  static Future<Map<String, dynamic>> rejectQuote(String quoteId) async {
    final response = await HttpUtil().post('quotes/$quoteId/reject');
    return response ?? {};
  }
}
