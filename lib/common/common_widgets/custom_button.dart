import 'package:flutter/material.dart';
import 'package:glazely/constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String mainText;
  final VoidCallback onTap;
  final IconData? icon;
  const CustomButton({required this.mainText, required this.onTap, this.icon ,super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppColors.primaryColor,
            AppColors.pinkColor,
            AppColors.primaryColor,
          ],
        ),
      ),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if(icon!=null) Icon(icon,color: AppColors.whiteColor,),
            if(icon!=null) SizedBox(width: 10,),
            Text(mainText,style: TextStyle(color: AppColors.whiteColor,fontSize: 18),),
          ],
        ),
      ),
    );
  }
}
