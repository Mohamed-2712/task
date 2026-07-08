import 'package:day_3/core/helpers/app_colors.dart';
import 'package:flutter/material.dart';

class AppFormField extends StatelessWidget {
  final String hintText;
  final bool? showEyeIcon;

  const AppFormField({
    super.key,
    required this.hintText,
    this.showEyeIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        suffixIcon: showEyeIcon == false
            ? SizedBox.shrink()
            : Icon(
                Icons.remove_red_eye_outlined,
                color: AppColors.primaryColor,
              ),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey),
        filled: true,
        fillColor: AppColors.fillFormField,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.fillFormField),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.primaryColor),
        ),
      ),
    );
  }
}
