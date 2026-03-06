import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tugasku/consts/app_consts.dart';
import 'package:tugasku/pages/auth/forgot_password/forgot_password_page.dart';
import 'package:tugasku/pages/auth/login/bloc/login_bloc.dart';
import 'package:tugasku/pages/home/dashboard_page.dart';
import 'package:tugasku/utils/app_navigation.dart';
import 'package:tugasku/utils/app_toast.dart';
import 'package:tugasku/utils/app_validators.dart';
import 'package:tugasku/widgets/forms/form_button_widget.dart';
import 'package:tugasku/widgets/forms/text_form_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;
  bool _hideText = true;
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailNode = FocusNode();
  final _passwordNode = FocusNode();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailNode.dispose();
    _passwordNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            setState(() => _isLoading = false);
            AppToast.snackBar(context, 'Berhasil Login');
            AppNavigation.push(
              context,
              const DashboardPage(),
              isReplacement: true,
            );
          } else if (state is LoginFailed) {
            setState(() => _isLoading = false);
            AppToast.snackBar(context, state.message);
          }
        },
        child: Form(
          key: _formKey,
          autovalidateMode: _autovalidateMode,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 56),
                Image.asset(
                  "assets/images/logo.png",
                  height: 185,
                  width: 185,
                ),
                const SizedBox(height: 8),
                const Text(
                  AppConsts.appName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 36,
                  ),
                ),
                const SizedBox(height: 30),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 5,
                        blurRadius: 10,
                        offset:
                            const Offset(0, 3), // changes position of shadow
                      ),
                    ],
                  ),
                  margin: const EdgeInsets.only(left: 30, right: 30),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Masuk",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextFormWidget(
                          label: 'Email',
                          keyboardType: TextInputType.emailAddress,
                          controller: _emailController,
                          isRequired: true,
                          node: _emailNode,
                          nextNode: _passwordNode,
                          validator: (s) => AppValidators.validateEmail(s),
                        ),
                        const SizedBox(height: 8),
                        TextFormWidget(
                          label: 'Password',
                          keyboardType: TextInputType.visiblePassword,
                          controller: _passwordController,
                          isRequired: true,
                          hideText: _hideText,
                          node: _passwordNode,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _hideText = !_hideText;
                              });
                            },
                            icon: Icon(
                              !_hideText
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                          validator: (s) => AppValidators.validateMinChar(
                            s,
                            label: 'Password',
                          ),
                          textInputAction: TextInputAction.done,
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              AppNavigation.push(
                                  context, const ForgotPasswordPage());
                            },
                            child: const Text('Lupa Password'),
                          ),
                        ),
                        SizedBox(
                          width: double.maxFinite,
                          child: FormButtonWidget(
                            text: 'Login',
                            isLoading: _isLoading,
                            onPressed: _login,
                          ),
                        ),
                        const SizedBox(height: 5),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _login() {
    if (_autovalidateMode == AutovalidateMode.disabled) {
      setState(() => _autovalidateMode = AutovalidateMode.always);
    }
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).requestFocus(FocusNode());
      setState(() => _isLoading = true);
      context.read<LoginBloc>().add(
            Login(
              email: _emailController.text,
              password: _passwordController.text,
            ),
          );
    }
  }
}
