import 'package:flutter/material.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/features/albums/models/album_model.dart';
import 'package:tunify_app/features/albums/services/album_service.dart';

class AlbumViewModel extends ChangeNotifier {
  AlbumService _albumService = AlbumService();
  bool _loading = false;
  AlbumModel? result;
  ErrorModel? error;

  bool get loading => _loading;

  Future<void> fetchAlbum(int albumId) async{
    _loading = true;
    error = null;
    result = null;
    notifyListeners();

    try {
     result = await _albumService.findAlbum(albumId); 
    } catch (e) {
      error = ErrorModel(500, e.toString());
    } finally {
      _loading = false;
      notifyListeners();
    }

  }

}