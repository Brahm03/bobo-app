import 'package:bobo_app/colors/app_colors.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppButton extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    this.padding,
    this.icon,
    this.isReverse = false,
    this.onTap,
  });

  // * ozgaruvchi turidan oldin ? ishlatilinsa demak qiymat
  // * null boladi bu degani bom bosh yoki hech narsa yoq

  // ! ozgaruvchi null bolmaydi ishlatishga ruxsat degain
  // * agar ozgaruvchi null kelsa va siz unga ! ishlatsangiz portlaydi

  final String text;
  final bool isReverse;
  final String? icon;
  final void Function()? onTap;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        padding: padding,
        backgroundColor: isReverse == true ? AppColors.grey : AppColors.primary,
        fixedSize: Size(300, 52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),
      onPressed: onTap,
      child: Row(
        spacing: icon != null ? 20 : 0,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon != null ? SvgPicture.asset(icon!, height: 24, width: 24,) : SizedBox(),
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: isReverse ? AppColors.primary : null,
            ),
          ),
        ],
      ),
    );
  }
}
