import 'package:flutter/material.dart';
import 'package:glazely/common/common_widgets/custom_button.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/app_images.dart';
import 'package:glazely/constants/routes.dart';
import 'package:glazely/onboarding/view/onboadring_screen_three.dart';

import 'package:glazely/onboarding/view/onboarding_tab_one.dart';
import 'package:glazely/onboarding/view/onboarding_tab_two.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();

  int currentIndex = 0;

  final List<Widget> tabs = [
    OnboardingTabOne(),
    OnboardingTabTwo(),
    OnboardingScreenThree()
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.onBoardingBg),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                children: tabs,
              ),
            ),

            //Bottom section (indicator + button)
            Column(
              children: [
                SmoothPageIndicator(
                  controller: controller,
                  count: tabs.length,
                  effect: ExpandingDotsEffect(
                    dotHeight: 8,
                    activeDotColor: AppColors.primaryColor,
                    dotColor: AppColors.inActiveDotColor,
                  ),
                  onDotClicked: (index) => controller.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  ),
                ),

                const SizedBox(height: 30),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CustomButton(
                    mainText: currentIndex == tabs.length - 1
                        ? "Get Started"
                        : "Next",
                    onTap: () {
                      if (currentIndex == tabs.length - 1) {
                        Navigator.pushReplacementNamed(context, Routes.homeScreen);
                      } else {
                        controller.nextPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                  ),
                ),
                SizedBox(height: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
