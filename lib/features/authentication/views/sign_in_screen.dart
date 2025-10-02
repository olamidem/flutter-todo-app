import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/core/common/widget/round_button.dart';
import 'package:todo_app/core/common/widget/white_space.dart';
import 'package:todo_app/core/res/app_colors.dart';
import 'package:todo_app/core/res/media_res.dart';
import 'package:todo_app/features/authentication/views/otp_verification_screen.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final boarder = OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(16),
    );
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Center(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 30),
            physics: PageScrollPhysics(),
            shrinkWrap: true,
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
              WhiteSpace(height: 20),
              TextField(
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: AppColors.darkBackground,
                  fontWeight: FontWeight.bold,
                ),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.light,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  focusedBorder: boarder,
                  enabledBorder: boarder,
                ),
              ),
              WhiteSpace(height: 20),
              RoundButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => OtpVerificationScreen()),
                  );
                },
                text: 'Send Code',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
