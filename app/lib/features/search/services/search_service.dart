import 'package:tunify_app/core/services/api_client.dart';
import 'package:tunify_app/core/utils/session.dart';
import 'package:tunify_app/features/search/models/search_model.dart';

class SearchService {
  final ApiClient api = ApiClient();
  final Session  session = Session();

  Future search(String q) async {
    final authToken = await session.getAccessToken();
    final response = await api.get(
      path: '/search', 
      headers: {'Authorization': 'Bearer $authToken'}, 
      queryParams: {'query': q}
    );
    final data = response?.data;
    return SearchModel.fromJson(data['result']);
  }
}