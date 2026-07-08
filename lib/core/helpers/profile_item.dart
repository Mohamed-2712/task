import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    required this.txt,
    required this.leadingIcon,
    this.trailing,
    this.isArrow = true,
  });
  final String txt;
  final IconData leadingIcon;
  final Widget? trailing;
  final bool isArrow;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(leadingIcon, color: AppColors.brownText),
      title: Text(txt, style: AppTextStyles.kText16Brown),
      trailing: isArrow
          ? Icon(Icons.arrow_forward_ios, color: AppColors.brownText)
          : trailing,
    );
  }
}
