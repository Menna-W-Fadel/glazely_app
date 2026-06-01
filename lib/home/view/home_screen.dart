import 'package:flutter/material.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/routes.dart';
import 'package:glazely/home/view/tabs/cart/cart_tab.dart';
import 'package:glazely/home/view/tabs/home_tab.dart';
import 'package:glazely/home/view/tabs/order_history_tab.dart';
import 'package:glazely/home/view/tabs/whishlist/whishlist_tab.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int currentIndex = 0;
  
  final List<Widget> screens = [
    HomeTab(),
    WhishlistTab(),
    CartTab(),
    OrderHistoryTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundBG,
      appBar: AppBar(
        backgroundColor: AppColors.backGroundBG,
        shadowColor: Color.fromARGB(84, 46, 45, 45),
        elevation: 1,
        title: Text(
          "Glazely",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, Routes.products),
            icon: Icon(
              Icons.shopping_bag_outlined,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
      body: screens[currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: currentIndex,
        height: 60,
        backgroundColor: Colors.transparent,
        color: AppColors.primaryColor,
        buttonBackgroundColor: AppColors.secondaryColor,
        animationDuration: const Duration(milliseconds: 300),
        items: const [
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.favorite, color: Colors.white),
          Icon(Icons.shopping_cart, color: Colors.white),
          Icon(Icons.receipt_long, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
