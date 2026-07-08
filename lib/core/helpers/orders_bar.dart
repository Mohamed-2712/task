import 'package:flutter/material.dart';

import '../../features/history.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class OrdersBar extends StatelessWidget {
  const OrdersBar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.whiteColor,
          elevation: 0,
          bottom: TabBar(
            indicatorSize: TabBarIndicatorSize.label,

            labelColor: AppColors.primaryColor,
            labelStyle: AppTextStyles.kText20Brown,

            unselectedLabelStyle: AppTextStyles.kText20Brown,

            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(color: Colors.orange, width: 4.0),
              borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
            ),

            tabs: const [
              Tab(text: 'Ongoing'),
              Tab(text: 'History'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(
              child: Text(
                'No Orders',
                style: AppTextStyles.kText20Brown.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            History(),
          ],
        ),
      ),
    );
  }
}
