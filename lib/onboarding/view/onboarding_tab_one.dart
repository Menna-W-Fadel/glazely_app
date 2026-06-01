import 'package:flutter/material.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/app_images.dart';

class OnboardingTabOne extends StatelessWidget {
  const OnboardingTabOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 50),
        Padding(
          padding: EdgeInsets.only(right: 15),
          child: Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: Text(
                "Skip",
                style: TextStyle(color: AppColors.greyText, fontSize: 14),
              ),
            ),
          ),
        ),
        SizedBox(height: 25),
        Image.asset(AppImages.onBoarding1, width: 300, height: 300),
        SizedBox(height: 15),
        Text(
          "Freshly Baked",
          style: TextStyle(
            color: AppColors.blackText,
            fontSize: 36,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 5),
        SizedBox(
          width: 320,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Enjoy donuts made with love and the finest ingredients, delivered fresh to your door.",
              style: TextStyle(color: AppColors.greyText, fontSize: 18),
            ),
          ),
        ),
      ],
    );
  }
}
