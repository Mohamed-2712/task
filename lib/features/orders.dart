import 'package:day_3/core/helpers/orders_bar.dart';
import 'package:flutter/material.dart';

import '../core/helpers/app_colors.dart';

class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          "Orders",
          style: TextStyle(color: AppColors.primaryColor, fontSize: 30),
        ),
        backgroundColor: AppColors.whiteColor,
        leading: Icon(Icons.arrow_back_ios_new),
      ),
      body: OrdersBar(),
    );
  }
}
