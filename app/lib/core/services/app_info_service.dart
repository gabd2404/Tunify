import 'package:package_info_plus/package_info_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';

class AppInfoService {
  // Singleton instance
  static final AppInfoService _instance = AppInfoService._internal();

  factory AppInfoService() => _instance;

  AppInfoService._internal();

  PackageInfo? packageInfo;
  AndroidDeviceInfo? androidInfo;

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    packageInfo = await PackageInfo.fromPlatform();

    final deviceInfoPlugin = DeviceInfoPlugin();

    androidInfo = await deviceInfoPlugin.androidInfo;

    _initialized = true;
  }

  int appVersionInt(String appVersion) {
    appVersion = appVersion.replaceAll('.', '');
    final appVersionToInt = int.parse(appVersion);
    return appVersionToInt;
  }
}