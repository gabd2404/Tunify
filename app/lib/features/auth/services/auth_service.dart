import 'package:tunify_app/core/services/api_client.dart';
import 'package:tunify_app/features/auth/models/auth_request_model.dart';
import 'package:tunify_app/features/auth/models/auth_response_model.dart';

class AuthService {
  final ApiClient api = ApiClient();

  Future login(AuthRequestModel request) async {
    final response = await api.post(path: '/login', headers: {}, postData: request.toJson(), queryParams: {});
    final result = response?.data;
    return AuthResponseModel.fromJson(result);
  }
}