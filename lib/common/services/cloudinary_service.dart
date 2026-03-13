// ── Cloudinary Client-Side Upload Service ──
//
// Pattern from mindwavemobile:
//   1. GET /cloudinary-config  → { cloudName, uploadPreset }
//   2. POST directly to Cloudinary upload API
//   3. Return { secureUrl, publicId } to caller
//
import 'package:dio/dio.dart';
import 'package:intecworks/common/utils/http_util.dart';
import 'package:intecworks/global.dart';

class CloudinaryUploadResult {
  final String secureUrl;
  final String publicId;

  const CloudinaryUploadResult({
    required this.secureUrl,
    required this.publicId,
  });
}

class CloudinaryService {
  CloudinaryService._();

  /// Cached config so we don't hit the backend on every upload.
  static String? _cloudName;
  static String? _uploadPreset;

  /// Fetch cloud name + unsigned upload preset from our backend.
  static Future<void> _ensureConfig() async {
    if (_cloudName != null && _uploadPreset != null) return;

    print('CloudinaryService: fetching config from backend...');
    final token = Global.storageService.getUserToken();
    print(
      'CloudinaryService: current auth token = "${token.isEmpty ? "(empty)" : "${token.substring(0, 20)}..."}"',
    );
    if (token.isEmpty) {
      throw Exception('No auth token available. Please log in again.');
    }
    final response = await HttpUtil().get('cloudinary-config');
    print('CloudinaryService: config response → $response');
    final data = (response is Map ? response['data'] : null) ?? {};
    _cloudName = data['cloudName'] as String?;
    _uploadPreset = data['uploadPreset'] as String?;

    if (_cloudName == null || _uploadPreset == null) {
      throw Exception(
        'Failed to fetch Cloudinary config from backend. '
        'cloudName=$_cloudName, uploadPreset=$_uploadPreset',
      );
    }
    print(
      'CloudinaryService: config OK → cloud=$_cloudName, preset=$_uploadPreset',
    );
  }

  /// Upload a single file to Cloudinary (unsigned, client-side).
  ///
  /// [filePath] – absolute path on device (from image_picker).
  /// [folder]   – Cloudinary folder, e.g. `intecworks/verification/id`.
  /// [resourceType] – `image`, `video`, or `auto` (default `image`).
  static Future<CloudinaryUploadResult> upload({
    required String filePath,
    String folder = 'intecworks',
    String resourceType = 'image',
  }) async {
    print('CloudinaryService: upload start → file=$filePath, folder=$folder');
    await _ensureConfig();

    final uploadUrl =
        'https://api.cloudinary.com/v1_1/$_cloudName/$resourceType/upload';
    print('CloudinaryService: uploading to $uploadUrl');

    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        filePath,
        filename: filePath.split('/').last,
      ),
      'upload_preset': _uploadPreset,
      'folder': folder,
    });

    final dio = Dio();
    final response = await dio.post(uploadUrl, data: formData);
    print('CloudinaryService: Cloudinary HTTP ${response.statusCode}');
    print('CloudinaryService: Cloudinary body → ${response.data}');

    if (response.statusCode != 200) {
      throw Exception('Cloudinary upload failed (HTTP ${response.statusCode})');
    }

    final secureUrl = response.data['secure_url'] as String?;
    final publicId = response.data['public_id'] as String?;

    if (secureUrl == null || publicId == null) {
      throw Exception('Cloudinary response missing secure_url or public_id');
    }

    return CloudinaryUploadResult(secureUrl: secureUrl, publicId: publicId);
  }

  /// Clear cached config (useful on logout).
  static void clearCache() {
    _cloudName = null;
    _uploadPreset = null;
  }
}
