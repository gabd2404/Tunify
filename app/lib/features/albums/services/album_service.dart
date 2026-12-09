import 'package:dio/dio.dart';
import 'package:tunify_app/core/services/api_client.dart';
import 'package:tunify_app/core/utils/session.dart';
import 'package:tunify_app/features/albums/models/album_model.dart';

class AlbumService {
  ApiClient api = ApiClient();
  Session session = Session();

  Future findAlbum(int albumId) async {
    final authToken = await session.getAccessToken();
    final response = await api.get(
      path: '/albums/$albumId',
      headers: {'Authorization': "Bearer $authToken"},
      queryParams: {},
    );
    final data = response?.data['result'];
    return AlbumModel.fromJson(data);
  }
}
