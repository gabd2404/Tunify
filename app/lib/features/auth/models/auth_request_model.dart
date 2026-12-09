class AuthRequestModel {
  final String email;
  final String psw;
  final String deviceName;

  AuthRequestModel(
    this.email,
    this.psw,
    this.deviceName
  );

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': psw,
      'device_name': deviceName
    };
  }
}