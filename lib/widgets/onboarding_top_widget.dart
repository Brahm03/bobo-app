import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingTopWidget extends StatelessWidget {
  const new({super.key, required this.image, required this.subTitle, required this.title});

  final String image;
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(image),
        SizedBox(height: 12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            spacing: 16,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                subTitle,
                style: GoogleFonts.poppins(fontSize: 15),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
