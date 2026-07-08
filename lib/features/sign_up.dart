import 'package:day_3/core/helpers/app_button.dart';
import 'package:day_3/core/helpers/app_colors.dart';
import 'package:day_3/core/helpers/app_form_field.dart';
import 'package:flutter/material.dart';

import '../core/helpers/app_text_styles.dart';
import 'home_page_screen.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "sign up",
          style: TextStyle(fontSize: 25, color: Color(0xffFF5E00)),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
          color: AppColors.primaryColor,
        ),
      ),
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Image.asset("assets/images/auth.png", height: 170),
            const SizedBox(height: 15),
            Text(
              "Please enter your information to \ncreate an account.",
              style: AppTextStyles.kText16Brown,
              textAlign: TextAlign.start,
            ),
            const SizedBox(height: 15),
            AppFormField(hintText: "Email"),
            const SizedBox(height: 10),
            AppFormField(hintText: "Password", showEyeIcon: true),
            const SizedBox(height: 10),
            AppFormField(hintText: "Confirm Password", showEyeIcon: true),
            const SizedBox(height: 10),
            const SizedBox(height: 10),
            AppButton(
              text: "sign up",
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => HomePageScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
