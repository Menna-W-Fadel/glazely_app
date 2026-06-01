import 'package:flutter/material.dart';
import 'package:glazely/common/model/donut_model.dart';
import 'package:glazely/constants/app_colors.dart';
import 'package:glazely/product_catalog/custom_widgets/product_card.dart';
import 'package:glazely/home/view/tabs/whishlist/services/favorite_service.dart';

class CustomSearch extends SearchDelegate<Donut?> {
  final List<Donut> allDonuts;

  CustomSearch(this.allDonuts)
      : super(
          searchFieldLabel: "Search for Flavors",
          searchFieldStyle: TextStyle(color: AppColors.greyText),
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.search,
        );
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      const Icon(Icons.search),
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
    @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
    @override
  Widget buildResults(BuildContext context) {
    final results = allDonuts.where((donut) {
      return donut.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    if (results.isEmpty) {
      return const Center(child: Text("No results found"));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final donut = results[index];

        return ProductCard(
          donut: donut,
          isFavorite: donut.isFavorite,
          onTap: () {  },
          onFavoriteToggle: () async {
            await FavoritesService.toggleFavorite(donut.id);
            donut.isFavorite = !donut.isFavorite;
          },
        );
      },
    );
  }

  @override
    @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = query.isEmpty
        ? []
        : allDonuts.where((donut) {
            return donut.title
                .toLowerCase()
                .contains(query.toLowerCase());
          }).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final donut = suggestions[index];

        return ListTile(
          leading: Image.asset(
            donut.image,
            width: 50,
            height: 50,
          ),
          title: Text(donut.title),
          subtitle: Text("\$ ${donut.price}"),
          onTap: () {
            query = donut.title;
            showResults(context);
          },
        );
      },
    );
  }
}

