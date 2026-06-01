import 'package:flutter/material.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/app_images.dart';

class OnboardingScreenThree extends StatefulWidget {
  const OnboardingScreenThree({super.key});

  @override
  State<OnboardingScreenThree> createState() =>
      _OnboardingScreenThreeState();
}

class _OnboardingScreenThreeState extends State<OnboardingScreenThree> {
  double imgOpacity1 = 0;
  double imgOpacity2 = 0;
  double imgOpacity3 = 0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() => imgOpacity2 = 1);
    });

    Future.delayed(const Duration(milliseconds: 1000), () {
      setState(() => imgOpacity3 = 1);
    });

    Future.delayed(const Duration(milliseconds: 1200), () {
      setState(() => imgOpacity1 = 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 350,
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // D2 (left)
              Positioned(
                top: 170,
                left: 40,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: imgOpacity2,
                  child: Image.asset(
                    AppImages.onBoardingD2,
                    width: 140,
                  ),
                ),
              ),
        
              // D3 (right)
              Positioned(
                top: 120,
                right: 40,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: imgOpacity3,
                  child: Image.asset(
                    AppImages.onBoardingD3,
                    width: 140,
                  ),
                ),
              ),
        
              // D1 (top)
              Positioned(
                top: 90,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: imgOpacity1,
                  child: Image.asset(
                    AppImages.onBoardingD1,
                    width: 280,
                  ),
                ),
              ),
            ],
            
          ),
        ),

        SizedBox(height: 100),
        Text(
          "Earn Sweet Rewards",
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
              "Join our community and earn points on every order to unlock exclusive perks.",
              style: TextStyle(color: AppColors.greyText, fontSize: 18),
            ),
          ),
        ),
      ],
    );
  }
}