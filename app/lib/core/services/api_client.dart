import 'package:dio/dio.dart';
import 'package:tunify_app/core/errors/app_exception.dart';
import 'package:tunify_app/core/utils/session.dart';

class ApiClient {
  final host = "http://api.example.com/api"; //Your host api endpoint
  final dio = Dio(); // With default `Options`.
  final session = Session();

  ApiClient() {
    configureDio();
  }

  void configureDio() async {
    // Set default configs
    dio.options.baseUrl = host;
    dio.options.connectTimeout = Duration(seconds: 120);
    dio.options.receiveTimeout = Duration(seconds: 120);
    var headers = {
      'content-type': 'application/json',
      'accept': 'application/json',
    };
    dio.options.headers = headers;
  }
  
  Future<Response?> get({required String path, required Map<String, dynamic> headers, required Map<String, dynamic> queryParams}) async {
    try {
      final request = await dio.get(path, queryParameters: queryParams, options: Options(headers: headers));
      return request;
    } on DioException catch (e) { 
      if (e.type == DioExceptionType.connectionTimeout) {
          throw AppException("Connessione timeout");
      }
  
      if (e.response?.statusCode == 401) {
        await session.logout();
          throw AppException(e.response?.data['message']);
      }
  
      if (e.response?.statusCode == 403) {
        throw AppException(e.response?.data['message']);
      }
  
  
      if (e.response?.statusCode == 404) {
        throw AppException(e.response?.data['message']);
      }
      
      throw AppException("Errore Server");
        
    } catch (_) {
      throw AppException("Errore insaspettato");
    }
  }

  Future<Response?> post({required String path, required Map<String, dynamic> headers, required Map<String, dynamic> queryParams, required Map<String, dynamic> postData}) async {
  try {
    final request = await dio.post(path, queryParameters: queryParams, data: postData, options: Options(headers: headers));
    return request;
  } on DioException catch (e) { 
    if (e.type == DioExceptionType.connectionTimeout) {
        throw AppException("Connessione timeout");
    }

    if (e.response?.statusCode == 401) {
      await session.logout();
      throw AppException(e.response?.data['message']);
    }

    if (e.response?.statusCode == 403) {
      throw AppException(e.response?.data['message']);
    }


    if (e.response?.statusCode == 404) {
      throw AppException(e.response?.data['message']);
    }

    if (e.response?.statusCode == 422) {
      throw AppException(e.response?.data['message']);
    }
    
    throw AppException("Errore Server");
      
    } catch (_) {
      throw AppException("Errore insaspettato");
    }
  }


}



