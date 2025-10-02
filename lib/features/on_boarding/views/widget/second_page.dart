import 'package:flutter/material.dart';
import 'package:todo_app/core/common/widget/round_button.dart';
import 'package:todo_app/core/common/widget/white_space.dart';
import 'package:todo_app/core/res/media_res.dart';
import 'package:todo_app/features/authentication/views/sign_in_screen.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(ImageRes.todo),
        WhiteSpace(height: 50),
        RoundButton(
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => SignInScreen()),
            );
          },
          text: 'Login with phone',
        ),
      ],
    );
  }
}
