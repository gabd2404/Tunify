import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomAlertDialog extends StatelessWidget {
  final String title;
  final String plot;
  final List<Widget> myActions;

  CustomAlertDialog(
    this.title,
    this.plot,
    this.myActions
  );

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color.fromARGB(255, 4, 30, 51),
      title: Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
      content: Text(plot, style: TextStyle(color: Colors.white)),
      actions: myActions,
    );
  }
}