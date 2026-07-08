import 'package:flutter/material.dart';

import 'app_text_styles.dart';

class HomeCategories extends StatefulWidget {
  const HomeCategories({super.key, required this.category});

  final Map<String, dynamic> category;

  @override
  State<HomeCategories> createState() => _HomeCategoriesState();
}

class _HomeCategoriesState extends State<HomeCategories> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: widget.category["color"],
          child: Image.asset(widget.category["image"], height: 90),
        ),
        const SizedBox(height: 8),
        Text(widget.category["name"], style: AppTextStyles.kText16Brown),
      ],
    );
  }
}
