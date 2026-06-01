import 'package:flutter/material.dart';
import 'package:glazely/common/model/donut_model.dart';
import 'package:glazely/common/services/donuts_services.dart';
import 'package:glazely/constants/routes.dart';
import 'package:glazely/home/view/tabs/empty_tab.dart';
import 'package:glazely/product_catalog/custom_widgets/product_card.dart';
import 'package:glazely/home/view/tabs/whishlist/services/favorite_service.dart';

class WhishlistTab extends StatefulWidget {
  const WhishlistTab({super.key});

  @override
  State<WhishlistTab> createState() => _WhishlistTabState();
}

class _WhishlistTabState extends State<WhishlistTab> {
  List<Donut> favoriteDonuts = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final donuts = await loadDonuts();
    final favoriteIds = await FavoritesService.getFavorites();

    setState(() {
      favoriteDonuts = donuts.where((d) => favoriteIds.contains(d.id)).toList();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    if (favoriteDonuts.isEmpty) {
      return Center(
        child: EmptyTab(
          title: "No favorites Found",
          textData:
              "Add delicious donuts, coffee, and more to your favorites from our product catalog.",
          buttonText: "Browse Our Menu",
          buttonOnTap: () {
            Navigator.pushReplacementNamed(context, Routes.products);
          },
        ),
      );
    }

    return ListView.builder(
      itemCount: favoriteDonuts.length,
      itemBuilder: (context, index) {
        final donut = favoriteDonuts[index];

        return ProductCard(
          donut: donut,
          isFavorite: true,
          onTap: () {},

          onFavoriteToggle: () async {
            await FavoritesService.toggleFavorite(donut.id);

            setState(() {
              favoriteDonuts.removeAt(index);
            });
          },
        );
      },
    );
  }
}
