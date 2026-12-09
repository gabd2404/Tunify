import 'package:tunify_app/core/services/api_client.dart';
import 'package:tunify_app/core/utils/session.dart';
import 'package:tunify_app/features/favorites/models/favorite_model.dart';

class FavoriteService {
  ApiClient api = ApiClient();
  Session session = Session();

  Future<FavoriteModel> getFavorites() async {
    final authToken = await session.getAccessToken();
    final response = await api.get(
      path: '/users/favorite/all',
      headers: {"Authorization": "Bearer $authToken"},
      queryParams: {},
    );
    final result = response!.data;
    return FavoriteModel.fromJson(result);
  }

  Future<int> addToFavorite(int itemId, String itemType) async {
    final authToken = await session.getAccessToken();
    final response = await api.post(
      path: '/users/favorite/add',
      headers: {"Authorization": "Bearer $authToken"},
      queryParams: {},
      postData: {"item_id": itemId, "item_type": itemType},
    );
    return 1;
  }

  Future<int> delFromFavorite(int itemId, String itemType) async {
    final authToken = await session.getAccessToken();
    final response = await api.post(
      path: '/users/favorite/delete',
      headers: {"Authorization": "Bearer $authToken"},
      queryParams: {},
      postData: {"item_id": itemId, "item_type": itemType},
    );
    return 1;
  }
}
