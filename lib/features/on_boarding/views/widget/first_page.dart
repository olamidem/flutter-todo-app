import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/core/common/widget/fading_text.dart';
import 'package:todo_app/core/common/widget/white_space.dart';
import 'package:todo_app/core/res/app_colors.dart';
import 'package:todo_app/core/res/media_res.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(ImageRes.todo),
          WhiteSpace(height: 60),
          FadingText(
            'ToDo with Riverpod',
            textAlign: TextAlign.center,
            fontSize: 30,
          ),
          WhiteSpace(height: 10),
          Text(
            'Welcome!!! Do you want to clear tasks super fast with ToDo?',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: AppColors.lightGrey,
            ),
          ),
        ],
      ),
    );
  }
}
