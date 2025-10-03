import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:todo_app/core/common/widget/white_space.dart';
import 'package:todo_app/core/res/app_colors.dart';
import 'package:todo_app/core/res/media_res.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(ImageRes.todo),
              WhiteSpace(height: 26),
              Pinput(
                length: 6,
                onCompleted: (pin) {
                  //!! Todo(Verify-OTP): send OTP to firebase for verification
                  
                },
                defaultPinTheme: PinTheme(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.light,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
