import 'package:flutter/material.dart';

class AppBarModel {

  final String title;
  bool backBtn = false;
  final bool centerTitle;

  AppBarModel({required this.title, this.backBtn = false, required this.centerTitle});
}