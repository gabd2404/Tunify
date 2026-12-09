import 'package:flutter/material.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/artists/services/artist_service.dart';

class ArtistViewModel extends ChangeNotifier{
  ArtistService _artistService = ArtistService();
  ArtistModel? result;
  ErrorModel? error;
  bool _loading = false;
  bool get loading => _loading;

  Future<void> fetchArtist(int artistId) async {
    _loading = true;
    error = null;
    result = null;
    notifyListeners();

    try {
      result = await _artistService.findArtist(artistId);
    } catch (e) {
      error = ErrorModel(500, e.toString());
    }

    _loading = false;
    notifyListeners();
  }
}