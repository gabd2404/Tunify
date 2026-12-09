import 'package:flutter/material.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/artists/services/artist_service.dart';
import 'package:tunify_app/features/favorites/models/favorite_model.dart';
import 'package:tunify_app/features/favorites/services/favorite_service.dart';

class FavoriteViewModel extends ChangeNotifier{
  FavoriteService _favoriteService = FavoriteService();
  FavoriteModel? result;
  ErrorModel? error;
  bool _loading = false;
  bool get loading => _loading;

  Future<void> fetchFavorites() async {
    _loading = true;
    error = null;
    result = null;
    notifyListeners();


    result = await _favoriteService.getFavorites();
    _loading = false;
    notifyListeners();
  }
}