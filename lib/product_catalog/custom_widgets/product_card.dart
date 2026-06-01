import 'package:flutter/material.dart';
import 'package:glazely/common/common_widgets/custom_button.dart';
import 'package:glazely/common/model/donut_model.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/home/view/tabs/cart/services/cart_services.dart';
import 'package:lottie/lottie.dart';

class ProductCard extends StatelessWidget {
  final Donut donut;
  final VoidCallback onTap;

  final VoidCallback onFavoriteToggle;
  final bool isFavorite;

  const ProductCard({
    super.key,
    required this.onTap,
    required this.onFavoriteToggle,
    required this.isFavorite,
    required this.donut,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Container(
          height: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                Stack(
                  children: [
                    Image.asset(
                      donut.image,
                      width: double.infinity,
                      height: 150,
                      fit: BoxFit.cover,
                    ),

                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: AppColors.whiteColor,
                        ),
                        child: IconButton(
                          onPressed: onFavoriteToggle,
                          icon: AnimatedSwitcher(
                            duration: Duration(milliseconds: 300),
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              key: ValueKey(isFavorite),
                              color: isFavorite
                                  ? Colors.red
                                  : AppColors.blackText,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      donut.title,
                      style: TextStyle(
                        color: AppColors.blackText,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      donut.price.toString(),
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  donut.description,
                  style: TextStyle(color: AppColors.greyText, fontSize: 14),
                ),

                const SizedBox(height: 20),

                CustomButton(
                  mainText: "Add To Cart",
                  onTap: () async {
                    await CartService.addToCart(donut.id);

                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) {
                        return Center(
                          child: Container(
                            width: 200,
                            height: 200,
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Lottie.asset(
                              "assets/animation/Shopping cart.json", 
                              repeat: false,
                            ),
                          ),
                        );
                      },
                    );
                    await Future.delayed(Duration(seconds: 2));

                    Navigator.pop(context); // close dialog
                  },
                  icon: Icons.shopping_cart,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
