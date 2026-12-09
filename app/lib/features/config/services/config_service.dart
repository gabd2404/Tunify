import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tunify_app/features/config/models/config_model_response.dart';
import 'package:tunify_app/core/models/error_model.dart';
import 'package:tunify_app/core/services/api_client.dart';
import 'package:flutter/material.dart';

class ConfigService {

  final ApiClient api = ApiClient();

  Future getConfig() async {
    final response = await api.get(path: '/config', headers: {}, queryParams: {});
    final result = response?.data['result'];
    return ConfigModelResp.fromJson(result);
  }
}