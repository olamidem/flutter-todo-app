import 'package:flutter/material.dart';
import 'package:todo_app/core/common/widget/round_button.dart';
import 'package:todo_app/core/common/widget/white_space.dart';
import 'package:todo_app/core/res/media_res.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(ImageRes.todo),
        WhiteSpace(height: 50),
        RoundButton(onPressed: () {}, text: 'Login with phone-no'),
      ],
    );
  }
}
