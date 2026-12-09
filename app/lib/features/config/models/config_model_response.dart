import 'package:flutter/material.dart';

class ConfigModelResp extends ChangeNotifier {
  final String appVersion;
  final String appChangelog;
  final String apkLink;

  ConfigModelResp(
    this.appVersion,
    this.appChangelog,
    this.apkLink
  );

  ConfigModelResp.fromJson(Map<String, dynamic> json)
    : appVersion = json['app_version'] as String,
      appChangelog = json['app_changelog'] as String,
      apkLink = json['apk_link'] as String;

}