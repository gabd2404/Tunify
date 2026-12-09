import 'package:tunify_app/core/services/api_client.dart';
import 'package:tunify_app/core/utils/session.dart';
import 'package:tunify_app/features/home/models/top_album_model.dart';
import 'package:tunify_app/features/home/models/top_artist_model.dart';
import 'package:tunify_app/features/profile/models/profile_model.dart';

class ProfileService {
  ApiClient api = ApiClient();
  Session session = Session();

  Future profileInfo() async {
    final authToken = await session.getAccessToken();
    final response = await api.get(
      path: '/users/info',
      headers: {'Authorization': "Bearer $authToken"},
      queryParams: {},
    );
    final data = response?.data;
    return ProfileModel.toJson(data['result']);
  }
}
