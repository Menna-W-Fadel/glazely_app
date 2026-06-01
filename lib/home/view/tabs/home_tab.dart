import 'package:flutter/material.dart';
import 'package:glazely/common/model/donut_model.dart';
import 'package:glazely/common/services/donuts_services.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/app_images.dart';
import 'package:glazely/constants/routes.dart';
import 'package:glazely/home/custom_widgets/features_card_donut.dart';
import 'package:glazely/home/custom_widgets/filtering_tab.dart';
import 'package:glazely/home/custom_widgets/popular_donut_card.dart';
import 'package:glazely/home/view/tabs/whishlist/services/favorite_service.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int selectedIndex = 0;
  final List<Map<String, dynamic>> tabs = [
    {"text": "All", "icon": Icons.apps},
    {"text": "Donuts", "icon": Icons.bakery_dining_outlined},
    {"text": "Coffee", "icon": Icons.coffee_outlined},
    {"text": "Deals", "icon": Icons.local_offer},
    {"text": "Popular", "icon": Icons.star},
  ];

  List<Donut> allDonuts = [];
  List<Donut> filteredDonuts = [];

  Future<void> loadData() async {
    final donuts = await loadDonuts();
    final favoriteIds = await FavoritesService.getFavorites();

    setState(() {
      allDonuts = donuts;

      for (var donut in allDonuts) {
        donut.isFavorite = favoriteIds.contains(donut.id);
      }

      filteredDonuts = allDonuts;
    });
  }

  void filterDonuts(String category) {
    setState(() {
      if (category == "All") {
        filteredDonuts = allDonuts;
      } else {
        filteredDonuts = allDonuts
            .where(
              (donut) => donut.category.toLowerCase() == category.toLowerCase(),
            )
            .toList();
      }
    });
  }

  @override
  void initState() {
    super.initState();
  }

  final ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
        child: Column(
          children: [
            SizedBox(height: 15),
            //title row
            Row(
              children: [
                Text(
                  "Sweetness in Every ",
                  style: TextStyle(color: AppColors.blackText, fontSize: 25),
                ),
                Text(
                  "Bite.",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 25,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            //Filter by Category Row
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(tabs.length, (index) {
                  final tab = tabs[index];

                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: FilteringTab(
                      text: tab["text"],
                      icon: tab["icon"],
                      isSelected: selectedIndex == index,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                        filterDonuts(tabs[index]["text"]);
                      },
                    ),
                  );
                }),
              ),
            ),
            SizedBox(height: 20),
            //title Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Featured",
                  style: TextStyle(
                    color: AppColors.blackText,
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, Routes.products),
                  child: Text(
                    "SEE ALL",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            //featured categories
            SizedBox(
              height: 380,
              child: SingleChildScrollView(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    FeaturesCardDonut(
                      featureTitle: "Wild Strawberry Dream",
                      image: AppImages.featuredCard1,
                      index: 0,
                      controller: _scrollController,
                    ),
                    FeaturesCardDonut(
                      featureTitle: "Choco Heaven",
                      image: AppImages.featuredCard4,
                      index: 1,
                      controller: _scrollController,
                    ),
                    FeaturesCardDonut(
                      featureTitle: "Pistachio Garden",
                      image: AppImages.featuredCard3,
                      index: 2,
                      controller: _scrollController,
                    ),
                    FeaturesCardDonut(
                      featureTitle: "Artisan Collection",
                      image: AppImages.featuredCard2,
                      index: 3,
                      controller: _scrollController,
                    ),
                  ],
                ),
              ),
            ),
            //popular section
            SizedBox(height: 30),

            //title Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Popular Now",
                  style: TextStyle(
                    color: AppColors.blackText,
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, Routes.products),
                  child: Text(
                    "SEE ALL",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            //popular now section cards
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PopularDonutCard(
                  image: AppImages.matcha,
                  title: "Matcha Bloom",
                  price: "\$ 4.50",
                ),
                PopularDonutCard(
                  image: AppImages.sparkle,
                  title: "Classic Sparkle",
                  price: "\$ 3.75",
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PopularDonutCard(
                  image: AppImages.caramel,
                  title: "Caramel Crunch",
                  price: "\$ 4.95",
                ),
                PopularDonutCard(
                  image: AppImages.lavander,
                  title: "Lavender Haze",
                  price: "\$ 5.20",
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
