import 'package:day_3/core/helpers/app_text_styles.dart';
import 'package:day_3/core/helpers/home_categories.dart';
import 'package:day_3/core/helpers/home_popular_deals.dart';
import 'package:flutter/material.dart';

import '../core/helpers/app_assets.dart';
import '../core/helpers/app_colors.dart';

class HomePageScreen extends StatelessWidget {
  const HomePageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> categories = [
      {"name": "Fruits", "image": AppAssets.fruits, "color": AppColors.fruits},
      {
        "name": "Vegetables",
        "image": AppAssets.vegetables,
        "color": AppColors.vegetables,
      },
      {"name": "Meat", "image": AppAssets.meat, "color": AppColors.meat},
      {"name": "Fish", "image": AppAssets.fish, "color": AppColors.fish},
      {
        "name": "Sea food",
        "image": AppAssets.seaFood,
        "color": AppColors.seaFood,
      },
      {"name": "Juice", "image": AppAssets.juice, "color": AppColors.juice},
      {
        "name": "Egg & Milk",
        "image": AppAssets.eggMilk,
        "color": AppColors.eggMilk,
      },
      {
        "name": "Ice Cream",
        "image": AppAssets.iceCream,
        "color": AppColors.iceCream,
      },
      {"name": "Cake", "image": AppAssets.cake, "color": AppColors.cake},
    ];

    List<Map<String, dynamic>> deals = [
      {"name": "Red Apple", "image": AppAssets.apple, "price": 4.99},
      {"name": "Original Banana", "image": AppAssets.banana, "price": 5.99},
      {"name": "Avocado Bowl", "image": AppAssets.avocado, "price": 24},
      {"name": "Salmon", "image": AppAssets.salmon, "price": 50},
    ];

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(10, 20, 10, 0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset("assets/images/complimentary-dish 1.png", width: 350),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "categories",
                    style: AppTextStyles.kText20Brown.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight(700),
                    ),
                  ),
                  Text(
                    "see all",
                    style: AppTextStyles.kText16Brown.copyWith(
                      color: AppColors.primaryColor,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return HomeCategories(category: category);
                  },
                  separatorBuilder: (context, index) => SizedBox(width: 20),
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "popular deals",
                    style: AppTextStyles.kText20Brown.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight(700),
                    ),
                  ),
                  Text(
                    "see all",
                    style: AppTextStyles.kText16Brown.copyWith(
                      color: AppColors.primaryColor,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final deal = deals[index];
                    return HomePopularDeals(deal: deal);
                  },
                  separatorBuilder: (context, index) => SizedBox(width: 20),
                  itemCount: deals.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
