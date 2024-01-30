import 'package:flutter/material.dart';

class AppToast {
  AppToast._();

  static void snackBar(BuildContext context, String message){
    SnackBar snackBar = SnackBar(content: Text(message));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
