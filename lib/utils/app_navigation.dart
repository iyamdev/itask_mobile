import 'package:flutter/material.dart';

class AppNavigation {
  static Future<T?> push<T extends Object?>(
    BuildContext context,
    Widget page, {
    bool isReplacement = false,
  }) {
    if (isReplacement) {
      return Navigator.pushReplacement<T, bool>(
        context,
        MaterialPageRoute(builder: (context) => page),
      );
    }
    return Navigator.push<T>(
        context,
        MaterialPageRoute(builder: (context) => page),
      );
  }
}
