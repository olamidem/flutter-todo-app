import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:todo_app/core/common/widget/fading_text.dart';
import 'package:todo_app/core/common/widget/white_space.dart';
import 'package:todo_app/core/res/app_colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:todo_app/features/on_boarding/views/widget/first_page.dart';
import 'package:todo_app/features/on_boarding/views/widget/second_page.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Stack(
          alignment: AlignmentGeometry.bottomCenter,
          children: [
            PageView(
              controller: pageController,
              children: [FirstPage(), SecondPage()],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
              ).copyWith(bottom: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      pageController.nextPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.bounceInOut,
                      );
                    },
                    child: Row(
                      children: [
                        Icon(
                          Ionicons.chevron_forward_circle,
                          size: 30,
                          color: AppColors.light,
                        ),
                        // WhiteSpace(width: 5),
                        // !! Skip
                        FadingText(
                          'Skip',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                  // !! swipe indicator
                  SmoothPageIndicator(
                    controller: pageController,
                    count: 2,
                    effect: WormEffect(
                      dotHeight: 12,
                      spacing: 10,
                      dotColor: AppColors.yellow,
                      activeDotColor: AppColors.light,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
