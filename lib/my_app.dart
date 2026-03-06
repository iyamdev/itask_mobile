import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tugasku/consts/app_consts.dart';
import 'package:tugasku/di/injector.dart';
import 'package:tugasku/pages/auth/forgot_password/bloc/forgot_password_bloc.dart';
import 'package:tugasku/pages/auth/login/bloc/login_bloc.dart';
import 'package:tugasku/pages/home/history/bloc/history_bloc.dart';
import 'package:tugasku/pages/home/home/bloc/task_bloc.dart';
import 'package:tugasku/pages/home/home/bloc/update_task_bloc.dart';
import 'package:tugasku/pages/home/profile/bloc/profile_bloc.dart';
import 'package:tugasku/pages/splash/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginBloc>(create: (context) => sl<LoginBloc>()),
        BlocProvider<ProfileBloc>(create: (context) => sl<ProfileBloc>()),
        BlocProvider<TaskBloc>(create: (context) => sl<TaskBloc>()),
        BlocProvider<UpdateTaskBloc>(create: (context) => sl<UpdateTaskBloc>()),
        BlocProvider<HistoryBloc>(create: (context) => sl<HistoryBloc>()),
        BlocProvider<ForgotPasswordBloc>(
            create: (context) => sl<ForgotPasswordBloc>()),
      ],
      child: MaterialApp(
        title: AppConsts.appName,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
          ),
          useMaterial3: true,
          inputDecorationTheme: InputDecorationTheme(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 0,
              horizontal: 10,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: Color(0xFFEBEBEB),
              ),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        home: const SplashPage(),
      ),
    );
  }
}
