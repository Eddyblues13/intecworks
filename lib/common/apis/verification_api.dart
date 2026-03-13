// ── Verification API ──
//
// Client-side Cloudinary upload pattern (same as mindwavemobile):
//   1. Upload files directly to Cloudinary from the Flutter app
//   2. Send the resulting secure_url + public_id to our backend
//
import 'package:intecworks/common/services/cloudinary_service.dart';
import 'package:intecworks/common/utils/http_util.dart';

class VerificationAPI {
  VerificationAPI._();

  /// Submit verification documents.
  ///
  /// Uploads each file to Cloudinary, then POSTs the URLs to the backend.
  static Future<Map<String, dynamic>> submit({
    required String idDocumentPath,
    String? certificationPath,
    String? portfolioImagePath,
  }) async {
    // ── Step 1: Upload ID document to Cloudinary ──
    final idResult = await CloudinaryService.upload(
      filePath: idDocumentPath,
      folder: 'intecworks/verification/id',
    );

    final body = <String, dynamic>{
      'idDocumentUrl': idResult.secureUrl,
      'idDocumentPublicId': idResult.publicId,
    };

    // ── Step 2: Upload certification (optional) ──
    if (certificationPath != null) {
      final certResult = await CloudinaryService.upload(
        filePath: certificationPath,
        folder: 'intecworks/verification/cert',
      );
      body['certificationUrl'] = certResult.secureUrl;
      body['certificationPublicId'] = certResult.publicId;
    }

    // ── Step 3: Upload portfolio (optional) ──
    if (portfolioImagePath != null) {
      final portfolioResult = await CloudinaryService.upload(
        filePath: portfolioImagePath,
        folder: 'intecworks/verification/portfolio',
      );
      body['portfolioUrl'] = portfolioResult.secureUrl;
      body['portfolioPublicId'] = portfolioResult.publicId;
    }

    // ── Step 4: Send URLs to our backend ──
    final response = await HttpUtil().post('verification/submit', data: body);
    return response is Map<String, dynamic> ? response : {};
  }

  /// Check verification status.
  static Future<Map<String, dynamic>> checkStatus() async {
    final response = await HttpUtil().get('verification/status');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Resubmit after rejection.
  ///
  /// Same pattern: upload to Cloudinary first, then send URLs.
  static Future<Map<String, dynamic>> resubmit({
    required String idDocumentPath,
    String? certificationPath,
  }) async {
    final idResult = await CloudinaryService.upload(
      filePath: idDocumentPath,
      folder: 'intecworks/verification/id',
    );

    final body = <String, dynamic>{
      'idDocumentUrl': idResult.secureUrl,
      'idDocumentPublicId': idResult.publicId,
    };

    if (certificationPath != null) {
      final certResult = await CloudinaryService.upload(
        filePath: certificationPath,
        folder: 'intecworks/verification/cert',
      );
      body['certificationUrl'] = certResult.secureUrl;
      body['certificationPublicId'] = certResult.publicId;
    }

    final response = await HttpUtil().post('verification/resubmit', data: body);
    return response is Map<String, dynamic> ? response : {};
  }
}
