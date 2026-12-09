import 'package:tunify_app/core/services/api_client.dart';
import 'package:tunify_app/core/utils/session.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';

class ArtistService {
  ApiClient api = ApiClient();
  Session session = Session();

  Future findArtist(int artistId) async {
    final authToken = await session.getAccessToken();
    final response = await api.get(
      path: "/artists/$artistId", 
      headers: {
        'Authorization': 'Bearer $authToken'
      }, 
      queryParams: {}, 
    );
    final data = response?.data;
    return ArtistModel.fromJson(data['result']);
  }
}