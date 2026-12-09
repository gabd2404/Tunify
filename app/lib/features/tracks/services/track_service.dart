import 'package:tunify_app/core/services/api_client.dart';
import 'package:tunify_app/core/utils/session.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';

class TrackService {
  final ApiClient api = ApiClient();
  final Session session = Session();

  Future<TrackModel> findTrackById(int trackId) async {
    final authToken = await session.getAccessToken();
    final response = await api.get(
      path: '/tracks/$trackId',
      headers: {'Authorization': 'Bearer $authToken'},
      queryParams: {},
    );
    final result = response!.data;
    return TrackModel.fromJson(result['data']);
  }
}
