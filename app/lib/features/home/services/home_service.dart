import 'package:tunify_app/core/services/api_client.dart';
import 'package:tunify_app/core/utils/session.dart';
import 'package:tunify_app/features/home/models/top_album_model.dart';
import 'package:tunify_app/features/home/models/top_artist_model.dart';

class HomeService {
  ApiClient api = ApiClient();
  Session session = Session();

  Future findSections(String sectionName) async {
    final authToken = await session.getAccessToken();
    final response = await api.get(
      path: '/home/',
      headers: {'Authorization': "Bearer $authToken"},
      queryParams: {},
    );
    final data = response?.data;
    List topArtist = data['top_artist'];
    List topAlbum = data['top_album'];
    switch (sectionName) {
      case "top_artist":
        return List<TopArtistModel>.from(
          topArtist.map((element) => TopArtistModel.fromJson(element)),
        );
        

      case "top_album": 
        return List<TopAlbumModel>.from(
          topAlbum.map((element) => TopAlbumModel.fromJson(element)),
        );
    }
  }
}
