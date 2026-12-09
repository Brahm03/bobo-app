import 'package:bobo_app/colors/app_colors.dart';
import 'package:bobo_app/screens/login_screen.dart';
import 'package:bobo_app/widgets/app_button.dart';
import 'package:bobo_app/widgets/onboarding_top_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_framework/responsive_framework.dart';

enum DeviceType { mobile, desktop, tablet, monitor }

class OnboardingBody extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingBody> createState() => _OnboardingBodyState();
}

class _OnboardingBodyState extends State<OnboardingBody> {
  List<String> images = [
    "assets/images/image1.png",
    "assets/images/image2.png",
    "assets/images/image3.png",
    "assets/images/image4.png",
  ];

  List<String> titles = [
    "Welcome to the most tastiest app",
    "We use nitro on bicycles for delivery!",
    "We’re the besties of birthday peoples",
    "Join to get the delicious quizines!",
  ];

  List<String> subTitles = [
    "You know, this app is edible meaning you can eat it!",
    "For very fast delivery we use nitro on bicycles, kidding, but we’re very fast.!",
    "We send cakes to our plus members, (only one cake per person)",
    "",
  ];

  PageController pageController = PageController();

  int currentIndex = 0;

  late DeviceType deviceType;

  void qurilmaniTekshirish() {
    final screenWidth = MediaQuery.sizeOf(context).width;
    // * ekrangi hajmi width
    if (screenWidth > 800 && screenWidth <= 1920) {
      deviceType = DeviceType.desktop;
    } else if (screenWidth > 450 && screenWidth <= 800) {
      deviceType = DeviceType.tablet;
    } else if (screenWidth > 1920) {
      deviceType = DeviceType.monitor;
    } else {
      deviceType = DeviceType.mobile;
    }
  }

  @override
  void initState() {
    super.initState();
    // * context ishlatish mumkun emas
    // * build ishga tushganini aniqla ishagan bolsa kegin funksiya ishlasin
    WidgetsBinding.instance.addPostFrameCallback((v) {
      // ? context ishlaydi
      qurilmaniTekshirish();
      setState(() {});
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: deviceType != DeviceType.mobile
          ? EdgeInsetsGeometry.symmetric(horizontal: 200)
          : EdgeInsetsGeometry.zero,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Text('Qurilma $deviceType', style: TextStyle(fontSize: 40)),
          SizedBox(
            height: currentIndex == images.length - 1
                ? MediaQuery.sizeOf(context).height * 0.62
                : MediaQuery.sizeOf(context).height * 0.7,
            child: PageView(
              physics: currentIndex == images.length - 1
                  ? NeverScrollableScrollPhysics()
                  : AlwaysScrollableScrollPhysics(),
              controller: pageController,
              onPageChanged: (value) {
                currentIndex = value;
                setState(() {});
              },
              children: List.generate(
                images.length,
                (index) => OnboardingTopWidget(
                  image: images[index],
                  subTitle: subTitles[index],
                  title: titles[index],
                ),
              ),
            ),
          ),
          Visibility(
            visible: currentIndex != images.length - 1,
            child: Row(
              spacing: 4,
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                images.length,
                (index) => index == images.length - 1
                    ? SizedBox()
                    : CircleAvatar(
                        radius: 6,
                        backgroundColor: currentIndex == index
                            ? AppColors.primary
                            : AppColors.grey,
                      ),
              ),
            ),
          ),
          SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Visibility(
              visible: currentIndex != images.length - 1,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: AppButton(
                      text: "Skip",
                      isReverse: true,
                      onTap: () {
                        pageController.animateToPage(
                          images.length - 1,
                          duration: Duration(milliseconds: 300),
                          curve: Curves.decelerate,
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    flex: 7,
                    child: AppButton(
                      text: "Next",
                      onTap: () {
                        pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.decelerate,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Visibility(
            visible: currentIndex == 3,
            child: AppButton(
              // padding: ,
              icon: 'assets/icons/apple.svg',
              text: "Continue with Apple",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
                // Toastification().show(
                //   style: ToastificationStyle.minimal,
                //   type: ToastificationType.info,
                //   title: Text('Apple orqali röyxatan ötiş tasdiqlanmagan'),
                // );
              },
            ),
          ),
          Visibility(
            visible: currentIndex == images.length - 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text('Or', style: GoogleFonts.poppins(fontSize: 15)),
            ),
          ),
          Visibility(
            visible: currentIndex == images.length - 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: AppButton(text: "", icon: "assets/icons/google.svg"),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: AppButton(
                      text: "",
                      icon: "assets/icons/facebook.svg",
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: AppButton(text: "", icon: "assets/icons/email.svg"),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
