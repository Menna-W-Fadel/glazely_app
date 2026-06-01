import 'package:flutter/material.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/app_images.dart';

class OnboardingTabTwo extends StatelessWidget {
  const OnboardingTabTwo({super.key});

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
        SizedBox(height: 15),
        Align(
          alignment: Alignment.centerRight,
          child: Image.asset(
            AppImages.onBoarding2,
            height: 320,
            width: 300,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(left: 25.0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Pick Your",
              style: TextStyle(color: AppColors.blackText, fontSize: 38),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 25),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Favorites",
              style: TextStyle(color: AppColors.primaryColor, fontSize: 38),
            ),
          ),
        ),
        SizedBox(height: 5),
        SizedBox(
          width: 320,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Customize your box with our wide selection of classic and seasonal flavors.",
              style: TextStyle(color: AppColors.greyText, fontSize: 18),
            ),
          ),
        ),
      ],
    );
  }
}
