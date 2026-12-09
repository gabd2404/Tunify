import 'package:flutter/material.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/features/profile/models/profile_model.dart';
import 'package:tunify_app/features/profile/services/profile_service.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileService _profileService = ProfileService();
  ProfileModel? result;
  bool _loading = false;

  ErrorModel? error;

  bool get loading => _loading;

  Future<void> fetchProfileInfo() async {
    _loading = true;
    error = null;
    result = null;
    notifyListeners();
    
    try{
     result = await _profileService.profileInfo();
    } catch (e) {
      error = ErrorModel(500, e.toString());
    }

    _loading = false;
    notifyListeners();
  }
}