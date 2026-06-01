import 'package:flutter/material.dart';
import 'package:glazely/constants/app_colors.dart';

class PopularDonutCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const PopularDonutCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
      child: Container(
        width: 150,
        height: 225,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.white,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 15),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(image, width: 120, height: 120),
              ),
            ),
            Text(
              title,
              style: TextStyle(color: AppColors.blackText, fontSize: 16),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  price,
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: AppColors.secondaryColor,
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.add, color: AppColors.blackText, size: 15),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
