import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/core/common/widget/round_button.dart';
import 'package:todo_app/core/common/widget/white_space.dart';
import 'package:todo_app/core/res/app_colors.dart';
import 'package:todo_app/core/res/media_res.dart';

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
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(top: 12.0, left: 14),
                    child: GestureDetector(
                      onTap: () {
                        showCountryPicker(
                          context: context,
                          onSelect: (code) {},
                          countryListTheme: CountryListThemeData(
                            backgroundColor: AppColors.darkBackground,
                            bottomSheetHeight:
                                MediaQuery.of(context).size.height * .6,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                          ),
                        );
                      },
                      child: Text(
                        '+358',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          color: AppColors.darkBackground,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  focusedBorder: boarder,
                  enabledBorder: boarder,
                ),
              ),
              WhiteSpace(height: 20),
              RoundButton(onPressed: () {}, text: 'Send Code'),
            ],
          ),
        ),
      ),
    );
  }
}
