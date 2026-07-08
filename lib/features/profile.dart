import 'package:day_3/core/helpers/app_colors.dart';
import 'package:day_3/core/helpers/profile_item.dart';
import 'package:flutter/material.dart';

import '../core/helpers/app_text_styles.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool isSwitchChecked = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios_new),
        backgroundColor: AppColors.whiteColor,
        centerTitle: true,
        title: Text(
          "Profile",
          style: AppTextStyles.kText20Brown.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ProfileItem(txt: "Edit Profile", leadingIcon: Icons.person),
          ProfileItem(txt: "Change Password", leadingIcon: Icons.key),
          ProfileItem(txt: "My Cards", leadingIcon: Icons.credit_card),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            child: Text(
              "App Settings",
              style: AppTextStyles.kText20Brown.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
          ),

          SwitchListTile(
            value: isSwitchChecked,
            onChanged: (value) {
              setState(() {
                isSwitchChecked = value;
              });
            },
            secondary: Icon(Icons.notifications, color: AppColors.brownText),
            title: Text("Notifications", style: AppTextStyles.kText16Brown),
            activeTrackColor: AppColors.primaryColor,
          ),
          ProfileItem(
            txt: "Language",
            leadingIcon: Icons.g_translate,
            isArrow: false,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("English", style: AppTextStyles.kText16Brown),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.brownText,
                  size: 16,
                ),
              ],
            ),
          ),
          ProfileItem(txt: "Logout", leadingIcon: Icons.logout, isArrow: false),
        ],
      ),
    );
  }
}
