import 'package:flutter/material.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/core/utils/session.dart';
import 'package:tunify_app/features/auth/models/auth_request_model.dart';
import 'package:tunify_app/features/auth/models/auth_response_model.dart';
import 'package:tunify_app/features/auth/services/auth_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthViewModel extends ChangeNotifier{

  final AuthService _authService = AuthService();
  final Session session = Session();
  final storage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
  );

  AuthResponseModel? loginData;


  bool _loading = false;
  bool _success = false;
  bool _isAuthenticated = false;
  ErrorModel? error;
  bool _initialized = false;

  bool get loading => _loading;
  bool get success => _success;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> init() async {
    if (_initialized) return;

    final accessToken = await session.getAccessToken();
    if (accessToken != null) {
      _isAuthenticated = true;
    }

    notifyListeners();
  }

  Future<void> doSignin(email, psw, deviceName) async {
    _loading = true;
    error = null;
    notifyListeners();

    AuthRequestModel authReqModel = AuthRequestModel(email, psw, deviceName);
    try {
      loginData = await _authService.login(authReqModel);
      _success = true;
    } catch (e) {
      error = ErrorModel(500, e.toString());
    }
    _loading = false;

    if(_success) {
      _isAuthenticated = true;
      await session.setAccessToken(loginData!.accessToken);
    }

    notifyListeners();
  }  



}