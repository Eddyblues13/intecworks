import 'package:flutter/widgets.dart';
import 'package:intecworks/common/service/storage_service.dart';

class Global {
  static late StorageService storageService;

  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    storageService = await StorageService().init();
  }
}
