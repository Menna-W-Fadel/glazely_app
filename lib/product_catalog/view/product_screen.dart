import 'package:flutter/material.dart';
import 'package:glazely/common/common_widgets/custom_search.dart';
import 'package:glazely/common/model/donut_model.dart';
import 'package:glazely/common/services/donuts_services.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/constants/routes.dart';
import 'package:glazely/home/custom_widgets/filtering_tab.dart';
import 'package:glazely/product_catalog/custom_widgets/product_card.dart';
import 'package:glazely/home/view/tabs/whishlist/services/favorite_service.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<Donut> allDonuts = [];
  List<Donut> filteredDonuts = [];

  int selectedIndex = 0;
  final List<Map<String, dynamic>> tabs = [
    {"text": "All", "icon": Icons.apps},
    {"text": "Donuts", "icon": Icons.bakery_dining_outlined},
    {"text": "Coffee", "icon": Icons.coffee_outlined},
    {"text": "Deals", "icon": Icons.local_offer},
  ];

  Future<void> loadData() async {
    final List<Donut> donuts = await loadDonuts();
    final List<int> favoriteIds = await FavoritesService.getFavorites();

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
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundBG,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushNamed(context, Routes.homeScreen);
            }
          },
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            color: AppColors.primaryColor,
          ),
        ),
        backgroundColor: AppColors.backGroundBG,
        shadowColor: Color.fromARGB(84, 46, 45, 45),
        elevation: 1,
        title: Text(
          "Glazely Products",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Column(
            children: [
              SizedBox(height: 25),
              GestureDetector(
                onTap: () async {
                  showSearch(
                    context: context,
                    delegate: CustomSearch(allDonuts),
                  );
                },
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Color(0xffE3DBD8),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: AppColors.greyText.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Color(0xff7A7674)),
                      const SizedBox(width: 10),
                      Text(
                        "Search for flavors...",
                        style: TextStyle(color: AppColors.greyText),
                      ),
                    ],
                  ),
                ),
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
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: filteredDonuts.length,
                itemBuilder: (context, index) {
                  final donut = filteredDonuts[index];

                  return ProductCard(
                    donut: donut,
                    isFavorite: donut.isFavorite,
                    onTap: () {},
                    onFavoriteToggle: () async {
                      await FavoritesService.toggleFavorite(donut.id);

                      setState(() {
                        donut.isFavorite = !donut.isFavorite;
                      });
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
