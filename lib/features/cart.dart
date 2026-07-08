import 'package:day_3/core/helpers/app_assets.dart';
import 'package:day_3/core/helpers/app_colors.dart';
import 'package:flutter/material.dart';

import '../core/helpers/cart_item.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "cart",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 24,
            fontWeight: FontWeight(700),
          ),
        ),
        leading: Icon(Icons.arrow_back_ios_new),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 420,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CartItem(
                    name: "red apple",
                    image: AppAssets.apple,
                    price: "\$4.99 kg",
                  ),
                  Divider(),
                  CartItem(
                    name: "original banana",
                    image: AppAssets.banana,
                    price: "\$5.99 kg",
                  ),
                  Divider(),
                  CartItem(
                    name: "avocado bowl",
                    image: AppAssets.avocado,
                    price: "\$24 st",
                  ),
                  Divider(),
                  CartItem(
                    name: "salmon",
                    image: AppAssets.salmon,
                    price: "\$50 kg",
                  ),
                  Divider(),
                ],
              ),
            ),
          ),

          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffFF5E00),
              fixedSize: const Size(300, 50),
            ),
            child: const Text("sign up", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
