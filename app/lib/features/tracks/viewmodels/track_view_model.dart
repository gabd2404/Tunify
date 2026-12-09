import 'package:flutter/material.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';
import 'package:tunify_app/features/tracks/services/track_service.dart';

class TrackViewModel extends ChangeNotifier {
  TrackService _trackService = TrackService();
  TrackModel? result;
  bool _loading = false;

  ErrorModel? error;

  bool get loading => _loading;

  Future<void> fetchTrackById(int trackId) async {
    _loading = true;
    error = null;
    result = null;
    notifyListeners();
    
    try{
     result = await _trackService.findTrackById(trackId);
    } catch (e) {
      error = ErrorModel(500, e.toString());
    }

    _loading = false;
    notifyListeners();
  }
}