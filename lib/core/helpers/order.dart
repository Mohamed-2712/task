import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class Order extends StatelessWidget {
  const Order({
    super.key,
    required this.orderNum,
    required this.orderStatus,
    required this.date,
    required this.price,
    this.isDelivered = true,
  });
  final int orderNum;
  final String orderStatus;
  final String date;
  final int price;
  final bool isDelivered;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: AppColors.primaryColor,
              radius: 25,
              child: Icon(
                Icons.shopping_bag_outlined,
                color: AppColors.whiteColor,
                size: 25,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Order #$orderNum", style: AppTextStyles.kText20Brown),
                Text(
                  orderStatus,
                  style: isDelivered
                      ? AppTextStyles.kText20Brown
                      : AppTextStyles.kText20Brown,
                ),
                Text(date, style: AppTextStyles.kText20Brown),
              ],
            ),
          ),

          Text(
            "\$$price",
            style: AppTextStyles.kText20Brown.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
