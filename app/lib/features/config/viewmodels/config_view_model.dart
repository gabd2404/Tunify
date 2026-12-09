import 'package:flutter/material.dart';
import 'package:tunify_app/core/services/app_info_service.dart';
import 'package:tunify_app/features/config/models/config_model_response.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/features/config/services/config_service.dart';

class ConfigViewModel extends ChangeNotifier {
  final ConfigService _configService = ConfigService();
  final AppInfoService appInfo = AppInfoService();
  ConfigModelResp? config;
  bool _loading = false;
  ErrorModel? error;

  bool get loading => _loading;

  Future<void> fetchConfig() async {

    _loading = true;
    error = null;
    config = null;
    notifyListeners();
    
    try {
      config = await _configService.getConfig();
    } catch (e) {
      error = ErrorModel(500, e.toString());
    }
    
    _loading = false;
    notifyListeners();
  }


}