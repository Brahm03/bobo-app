import 'package:bobo_app/widgets/app_button.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_storage/get_storage.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool yozdimi = false;

  @override
  void initState() {
    super.initState();
    emailController.addListener(() {
      print('Email kiritilmoqda');
      if (emailController.text.isNotEmpty &&
          passwordController.text.isNotEmpty) {
        yozdimi = true;
        setState(() {});
      } else {
        yozdimi = false;
        setState(() {});
      }
    });
    passwordController.addListener(() {
      print('Password kiritilmoqda');
      if (emailController.text.isNotEmpty &&
          passwordController.text.isNotEmpty) {
        yozdimi = true;
        setState(() {});
      } else {
        yozdimi = false;
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: SvgPicture.asset('assets/icons/logo.svg')),
      body: Column(
        children: [
          TextFormField(controller: emailController),
          TextFormField(controller: passwordController),
          Spacer(),
          AppButton(
            text: 'Log in',
            onTap: yozdimi == true
                ? ()async{
                    await GetStorage().write("email", emailController.text);
                    await GetStorage().write("password", passwordController.text);
                  }
                : null,
          ),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}
