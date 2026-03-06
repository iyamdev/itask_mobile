import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tugasku/consts/app_consts.dart';
import 'package:tugasku/pages/auth/forgot_password/bloc/forgot_password_bloc.dart';
import 'package:tugasku/utils/app_toast.dart';
import 'package:tugasku/utils/app_validators.dart';
import 'package:tugasku/widgets/forms/form_button_widget.dart';
import 'package:tugasku/widgets/forms/text_form_widget.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  bool _isLoading = false;
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  final _emailController = TextEditingController();
  final _emailNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: BlocListener<ForgotPasswordBloc, ForgotPasswordState>(
        listener: (context, state) {
          if (state is ForgotPasswordSuccess) {
            setState(() => _isLoading = false);
            AppToast.snackBar(context, state.message);
            _emailController.clear();
          } else if (state is ForgotPasswordFailed) {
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
                          "Lupa Password",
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
                          validator: (s) => AppValidators.validateEmail(s),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.maxFinite,
                          child: FormButtonWidget(
                            text: 'Kirim',
                            isLoading: _isLoading,
                            onPressed: _send,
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

  void _send() {
    if (_autovalidateMode == AutovalidateMode.disabled) {
      setState(() => _autovalidateMode = AutovalidateMode.always);
    }
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).requestFocus(FocusNode());
      setState(() => _isLoading = true);
      context.read<ForgotPasswordBloc>().add(
            ForgotPasswordEvent.send(_emailController.text),
          );
    }
  }
}
