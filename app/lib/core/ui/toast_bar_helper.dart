import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastBarHelper {
  late FToast fToast;
  static final ToastBarHelper _instance = ToastBarHelper._internal();
  factory ToastBarHelper() => _instance;
  ToastBarHelper._internal();
  static final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
  OverlayEntry? _overlayEntry;

  static const toastLenght = Toast.LENGTH_SHORT;
  static const gravity = ToastGravity.BOTTOM;

  void error({
    required String message,
  }) {
    final messenger = scaffoldMessengerKey.currentState;

    if (messenger == null) return;

    Fluttertoast.showToast(
        msg: message,
        toastLength: toastLenght,
        gravity: gravity,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0
    );
  }

  void success({
    required String message,
  }) {
    final messenger = scaffoldMessengerKey.currentState;

    if (messenger == null) return;

    Fluttertoast.showToast(
        msg: message,
        toastLength: toastLenght,
        gravity: gravity,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0
    );
  }
}