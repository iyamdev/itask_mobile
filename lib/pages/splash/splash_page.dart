import 'package:flutter/material.dart';
import 'package:tugasku/consts/app_consts.dart';
import 'package:tugasku/di/injector.dart';
import 'package:tugasku/pages/auth/login/login_page.dart';
import 'package:tugasku/pages/home/dashboard_page.dart';
import 'package:tugasku/services/preferences_service.dart';
import 'package:tugasku/utils/app_navigation.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    Future.microtask(() {
      Future.delayed(
        const Duration(milliseconds: 700),
        () {
          final preference = sl<PreferencesService>();
          if (preference.getBool(kIsLogin, false)!) {
            AppNavigation.push(
              context,
              const DashboardPage(),
              isReplacement: true,
            );
          } else {
            AppNavigation.push(
              context,
              const LoginPage(),
              isReplacement: true,
            );
          }
        },
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 200,
            ),
            const SizedBox(height: 8),
            const Text(
              AppConsts.appName,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 36,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
