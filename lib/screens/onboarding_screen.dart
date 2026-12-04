import 'package:bobo_app/colors/app_colors.dart';
import 'package:bobo_app/widgets/app_button.dart';
import 'package:bobo_app/widgets/onboarding_top_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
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

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: SvgPicture.asset('assets/icons/logo.svg')),
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.7,
            child: PageView(
              physics: currentIndex == images.length - 1 ? NeverScrollableScrollPhysics() : AlwaysScrollableScrollPhysics(),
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
              visible: currentIndex != images.length -1,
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
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
