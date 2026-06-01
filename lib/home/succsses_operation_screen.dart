import 'package:flutter/material.dart';
import 'package:glazely/common/common_widgets/custom_button.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/app_images.dart';
import 'package:glazely/constants/routes.dart';
import 'package:lottie/lottie.dart';

class SuccssesOperationScreen extends StatelessWidget {
  const SuccssesOperationScreen({super.key});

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
          children: [
            SizedBox(height: 25),
            LottieBuilder.asset(
              "assets/animation/coffee and donut.json",
              width: 300,
              height: 300,
              repeat: true,
              animate: true,
            ),
            SizedBox(height: 30),
            Text(
              "Sweet Success!",
              style: TextStyle(
                color: AppColors.blackText,
                fontSize: 36,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(left:20.0),
              child: Row(
                children: [
                  Text(
                    "Your order ",
                    style: TextStyle(color: AppColors.greyText, fontSize: 18),
                  ),
                  Text(
                    "#12345 ",
                    style: TextStyle(color: AppColors.primaryColor, fontSize: 18),
                  ),
                  Text(
                    "has been placed ",
                    style: TextStyle(color: AppColors.greyText, fontSize: 18),
                  ),
                ],
              ),
            ),
            Text(
              "and is being prepared with love.",
              style: TextStyle(color: AppColors.greyText, fontSize: 18),
            ),
           
            SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: CustomButton(
                mainText: "Continue Shopping",
                onTap: () =>
                    Navigator.pushReplacementNamed(context, Routes.homeScreen),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
