import 'package:flutter/material.dart';
import 'package:glazely/common/common_widgets/custom_button.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/app_images.dart';

class EmptyTab extends StatelessWidget {
  final String title;
  final String textData;
  final String buttonText;
  final VoidCallback buttonOnTap;
  const EmptyTab({
    super.key,
    required this.title,
    required this.textData,
    required this.buttonText,
    required this.buttonOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30),
        Image.asset(AppImages.emptyPicture, height: 300,),
        //SizedBox(height: 20,),
        Align(
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              color: AppColors.blackText,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        // SizedBox(height: 10,),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Text(
                textData,
                style: TextStyle(color: AppColors.greyText, fontSize: 14,),
              ),
            ),
          ),
        ),
        SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: CustomButton(mainText: buttonText, onTap: buttonOnTap),
        ),
      ],
    );
  }
}
