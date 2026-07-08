import 'package:day_3/core/helpers/home_categories.dart';
import 'package:flutter/material.dart';

import '../core/helpers/app_assets.dart';
import '../core/helpers/app_colors.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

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

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Categories",
          style: TextStyle(
            color: Color(0xffFF5E00),
            fontSize: 24,
            fontWeight: FontWeight(700),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  hintText: "search",
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xffF3F3F3),
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xffF3F3F3)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xffFF5E00)),
                  ),
                ),
              ),
              SizedBox(height: 20),

              SizedBox(
                height: 390,
                child: GridView.builder(
                  itemCount: categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 40,
                  ),
                  itemBuilder: (context, index) {
                    return HomeCategories(category: categories[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
