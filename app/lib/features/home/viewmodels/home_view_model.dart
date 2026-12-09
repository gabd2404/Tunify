import 'package:flutter/material.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/features/home/models/top_album_model.dart';
import 'package:tunify_app/features/home/models/top_artist_model.dart';
import 'package:tunify_app/features/home/services/home_service.dart';

class HomeViewModel extends ChangeNotifier {
  HomeService _homeService = HomeService();
  List<TopAlbumModel> albums = [];
  List<TopArtistModel> artists = [];
  bool _loading = false;
  bool get loading => _loading;
  ErrorModel? error;

  Future<void> fetchSections() async {
    _loading = true;
    notifyListeners();

    try {
      albums = await _homeService.findSections('top_album');
      artists = await _homeService.findSections('top_artist');
    } catch (e) {
      error = ErrorModel(500, e.toString());
    }

    _loading = false;
    notifyListeners();
  }
}