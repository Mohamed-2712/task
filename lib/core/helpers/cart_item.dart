import 'package:day_3/core/helpers/app_colors.dart';
import 'package:flutter/cupertino.dart';

import 'counter.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  final String name;
  final String image;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceAround,
      children: [
        Image.asset(image, height: 90),
        Column(
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight(700),
                color: AppColors.brownText,
              ),
            ),
            Counter(),
          ],
        ),
        Text(price, style: TextStyle(fontSize: 20, color: AppColors.brownText)),
      ],
    );
  }
}
