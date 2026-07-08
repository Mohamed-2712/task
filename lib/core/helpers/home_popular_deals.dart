import 'package:day_3/core/helpers/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_text_styles.dart';

class HomePopularDeals extends StatelessWidget {
  const HomePopularDeals({super.key, required this.deal});

  final Map<String, dynamic> deal;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.grey.withValues(alpha: 1), blurRadius: 5),
        ],
      ),
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(deal["image"], height: 85),
          SizedBox(height: 10),
          Text(deal["name"], style: AppTextStyles.kText16Brown),
          Text(
            "1kg,price",
            style: TextStyle(fontSize: 12, color: Color(0xff929292)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${deal["price"]}\$",
                style: AppTextStyles.kText20Brown.copyWith(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight(700),
                ),
              ),
              Icon(Icons.add_circle, color: Colors.green, size: 30),
            ],
          ),
        ],
      ),
    );
  }
}
