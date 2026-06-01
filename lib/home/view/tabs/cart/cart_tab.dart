import 'package:flutter/material.dart';
import 'package:glazely/common/common_widgets/custom_button.dart';
import 'package:glazely/common/model/donut_model.dart';
import 'package:glazely/common/services/donuts_services.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/routes.dart';
import 'package:glazely/home/view/tabs/cart/custom_widgets/order_card.dart';
import 'package:glazely/home/view/tabs/cart/model/cart_item.dart';
import 'package:glazely/home/view/tabs/cart/services/cart_services.dart';
import 'package:glazely/home/view/tabs/empty_tab.dart';
import 'package:lottie/lottie.dart';

class CartTab extends StatefulWidget {
  const CartTab({super.key});

  @override
  State<CartTab> createState() => _CartTabState();
}

class _CartTabState extends State<CartTab> {
  double taxRate = 0.14;
  double deliveryFee = 20.0;

  double discount = 0;
  String appliedPromo = "";

  List<Donut> allDonuts = [];
  List<CartItem> cartItems = [];

  final TextEditingController promoController = TextEditingController();

  @override
  void dispose() {
    promoController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    loadCart();
  }

  Future<void> loadCart() async {
    final donuts = await loadDonuts();
    final cart = await CartService.getCart();

    setState(() {
      allDonuts = donuts;
      cartItems = cart;
    });
  }

  Donut getDonutById(int id) {
    return allDonuts.firstWhere((d) => d.id == id);
  }

  double getSubTotal() {
    double total = 0;

    for (var item in cartItems) {
      final donut = getDonutById(item.id);
      total += donut.price * item.quantity;
    }

    return total;
  }

  double getTax() {
    return getSubTotal() * taxRate;
  }

  double getTotal() {
    double subTotal = getSubTotal();

    double dynamicDiscount = 0;

    if (appliedPromo == "SAVE10") {
      dynamicDiscount = subTotal * 0.10;
    } else if (appliedPromo == "FREEDEL") {
      dynamicDiscount = deliveryFee;
    } else if (appliedPromo == "WELCOME") {
      dynamicDiscount = 15;
    }

    return subTotal + (subTotal * taxRate) + deliveryFee - dynamicDiscount;
  }

  void applyPromo(String code) {
    setState(() {
      appliedPromo = code;

      if (code == "SAVE10") {
        discount = getSubTotal() * 0.10;
      } else if (code == "FREEDEL") {
        discount = deliveryFee;
      } else if (code == "WELCOME") {
        discount = 15;
      } else {
        discount = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (cartItems.isEmpty) {
      return EmptyTab(
        title: "No Products Added",
        textData:
            "Add hand-glazed donuts, artisan coffee, and more to your cart to begin indulging in your boutique selection.",
        buttonText: "Browse Products",
        buttonOnTap: () {
          Navigator.pushReplacementNamed(context, Routes.products);
        },
      );
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: Row(
              children: [
                Text(
                  "My ",
                  style: TextStyle(color: AppColors.blackText, fontSize: 25),
                ),
                Text(
                  "Cart",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 25,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: Align(
              alignment: AlignmentGeometry.topLeft,
              child: Text(
                "Indulge in your curated selection.",
                style: TextStyle(color: AppColors.greyText, fontSize: 16),
              ),
            ),
          ),
          SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              final cartItem = cartItems[index];
              final donut = getDonutById(cartItem.id);

              return OrderCard(
                imgpath: donut.image,
                productName: donut.title,
                productPrice: donut.price,
                onDelete: () async {
                  await CartService.removeFromCart(donut.id);
                  loadCart();
                },
                onQuantityChanged: (qty) async {
                  await CartService.updateQuantity(donut.id, qty);
                  loadCart();
                },
                initialQuantity: cartItem.quantity,
              );
            },
          ),

          //Add promo code
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.filterBG,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: promoController,
                    decoration: InputDecoration(
                      iconColor: AppColors.blackText,
                      icon: Icon(Icons.discount_outlined),
                      hintText: "Enter promo code",
                      hintStyle: TextStyle(
                        color: AppColors.blackText,
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    applyPromo(promoController.text.trim());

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
                            child: (discount > 0)
                                ? Lottie.asset(
                                    "assets/animation/success confetti.json",
                                    repeat: false,
                                  )
                                : Lottie.asset(
                                    "assets/animation/Invalid.json",
                                    repeat: false,
                                  ),
                          ),
                        );
                      },
                    );
                    await Future.delayed(Duration(seconds: 2));

                    Navigator.pop(context);

                    // close dialog
                  },
                  child: Text(
                    "Apply",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// TOTAL
          Container(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                /// SUBTOTAL
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Subtotal",
                      style: TextStyle(
                        color: AppColors.greyText,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "\$ ${getSubTotal().toStringAsFixed(2)}",
                      style: TextStyle(
                        color: AppColors.blackText,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                /// TAX
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tax",
                      style: TextStyle(
                        color: AppColors.greyText,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "\$ ${getTax().toStringAsFixed(2)}",
                      style: TextStyle(
                        color: AppColors.blackText,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                /// DELIVERY
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Delivery",
                      style: TextStyle(
                        color: AppColors.greyText,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "\$ ${deliveryFee.toStringAsFixed(2)}",
                      style: TextStyle(
                        color: AppColors.blackText,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                /// DISCOUNT
                if (discount > 0)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Discount",
                        style: TextStyle(
                          color: AppColors.greyText,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        "- \$ ${discount.toStringAsFixed(2)}",
                        style: TextStyle(
                          color: AppColors.secondaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                const Divider(height: 20),

                /// TOTAL
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total",
                      style: TextStyle(
                        color: AppColors.blackText,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      "\$ ${getTotal().toStringAsFixed(2)}",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(25.0),
            child: CustomButton(
              mainText: "Checkout",
              onTap: () async {
                await CartService.clearCart();

                setState(() {
                  cartItems.clear();
                  discount = 0;
                  appliedPromo = "";
                  promoController.clear();
                });

                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.succsessScreen,
                  (route) => false,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
