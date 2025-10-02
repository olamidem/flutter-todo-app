import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/core/common/widget/white_space.dart';
import 'package:todo_app/core/res/app_colors.dart';
import 'package:todo_app/core/res/media_res.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 30),
          children: [
            Image.asset(ImageRes.todo),
            WhiteSpace(height: 20),
            Text(
              'Enter your phone number to get the verification code',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 17,
                color: AppColors.light,
                fontWeight: FontWeight.w500,
              ),
            ),
            TextField(
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: AppColors.light,
                fontWeight: FontWeight.bold,
              ),
              keyboardType: TextInputType.number,
              decoration: InputDecoration(),
            ),
          ],
        ),
      ),
    );
  }
}
