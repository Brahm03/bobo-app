import 'package:bobo_app/colors/app_colors.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppButton extends StatelessWidget {
  const new({super.key, required this.text, this.isReverse = false, this.onTap});

  final String text;
  final bool isReverse;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: isReverse == true ? AppColors.grey : AppColors.primary,
        fixedSize: Size(300, 52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),
      onPressed: onTap,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: isReverse ? AppColors.primary : null,
        ),
      ),
    );
  }
}
