import 'package:flutter/material.dart';
import 'package:itask/di/injector.dart';
import 'package:itask/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}
