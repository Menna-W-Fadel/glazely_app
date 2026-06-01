import 'package:flutter/material.dart';
import 'package:glazely/constants/app_colors.dart';

class FeaturesCardDonut extends StatelessWidget {
  final String featureTitle;
  final String image;
  final int index;
  final ScrollController controller;

  const FeaturesCardDonut({
    super.key,
    required this.featureTitle,
    required this.image,
    required this.index,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        double offset = 0;

        if (controller.hasClients) {
          offset = controller.offset / 200 - index;
        }

        double translateY = offset.abs() * 20; 

        return Transform.translate(
          offset: Offset(0, translateY), 
          child: child,
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
        child: Container(
          width: 250,
          height: 320,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            image: DecorationImage(
              image: AssetImage(image),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withValues(alpha: 0.2),
                BlendMode.darken,
              ),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Text(
                  featureTitle,
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}