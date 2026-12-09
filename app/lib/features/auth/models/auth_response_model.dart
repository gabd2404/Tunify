class AuthResponseModel {
  final String accessToken;

  AuthResponseModel(
    this.accessToken,
  );

  AuthResponseModel.fromJson(Map<String, dynamic> json) :
    accessToken = json['access_token'];

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken
    };
  }
}