import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/core/res/app_colors.dart';

class RoundButton extends StatelessWidget {
  const RoundButton({super.key, required this.onPressed, required this.text});

  // final void Function() onPressed;
  final VoidCallback? onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.light,
        minimumSize: Size(size.width * .9, size.height * .06),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.darkBackground,
        ),
      ),
    );
  }
}
