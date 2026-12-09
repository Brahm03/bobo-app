import 'package:bobo_app/colors/app_colors.dart';
import 'package:bobo_app/screens/login_screen.dart';
import 'package:bobo_app/widgets/app_button.dart';
import 'package:bobo_app/widgets/onboarding_body.dart';
import 'package:bobo_app/widgets/onboarding_top_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:toastification/toastification.dart';

class OnboardingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: SvgPicture.asset('assets/icons/logo.svg')),
      body: OnboardingBody(),
    );
  }
}
