import 'package:flutter/material.dart';
import 'package:itask/consts/app_consts.dart';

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
        const Duration(milliseconds: 500),
        () {
          
        },
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            )
          ],
        ),
      ),
    );
  }
}
