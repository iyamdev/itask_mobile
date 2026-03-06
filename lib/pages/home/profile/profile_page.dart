import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tugasku/models/auth/login_response.dart';
import 'package:tugasku/pages/auth/login/login_page.dart';
import 'package:tugasku/pages/home/profile/bloc/profile_bloc.dart';
import 'package:tugasku/utils/app_navigation.dart';
import 'package:tugasku/widgets/forms/form_button_widget.dart';
import 'package:tugasku/widgets/forms/text_form_widget.dart';
import 'package:tugasku/widgets/spacer/form_spacer.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  User? user;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ProfileBloc>().add(const ProfileEvent.getProfile());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is SuccessGetProfile) {
          setState(() {
            isLoading = false;
            user = state.user;
          });
        }
        if (state is SuccessLogout) {
          AppNavigation.push(
            context,
            const LoginPage(),
            isReplacement: true,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Profile'),
          centerTitle: true,
        ),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    TextFormWidget(
                      label: 'Nama',
                      controller:
                          TextEditingController(text: user?.name ?? '-'),
                      enabled: false,
                    ),
                    FormSpacer.normal,
                    TextFormWidget(
                      label: 'Email',
                      controller:
                          TextEditingController(text: user?.email ?? '-'),
                      enabled: false,
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.maxFinite,
                      child: FormButtonWidget(
                        text: 'Logout',
                        icon: Icons.exit_to_app_outlined,
                        color: Colors.red,
                        onPressed: () {
                          context
                              .read<ProfileBloc>()
                              .add(const ProfileEvent.logout());
                        },
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
