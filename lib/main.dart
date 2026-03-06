import 'package:flutter/material.dart';
import 'package:tugasku/di/injector.dart';
import 'package:tugasku/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}
