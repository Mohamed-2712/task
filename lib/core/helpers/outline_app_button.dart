import 'package:day_3/core/helpers/app_colors.dart';
import 'package:flutter/material.dart';

class OutlineAppButton extends StatelessWidget {
  const OutlineAppButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: AppColors.primaryColor),
        fixedSize: Size(300, 50),
      ),
      child: Text(text, style: TextStyle(color: AppColors.primaryColor)),
    );
  }
}
