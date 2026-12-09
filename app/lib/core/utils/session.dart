import 'package:flutter_secure_storage/flutter_secure_storage.dart';
class Session {
  final storage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
  );

  getAccessToken() async {
    final accessToken = await storage.read(key: 'access_token');
    return accessToken;
  }

  setAccessToken(String token) async {
    await storage.write(key: 'access_token', value: token);
  }


  logout() async {
    await storage.delete(key: 'access_token');
  }

}