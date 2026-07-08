import 'package:day_3/core/helpers/app_colors.dart';
import 'package:day_3/core/helpers/app_text_styles.dart';
import 'package:day_3/features/home_page_screen.dart';
import 'package:day_3/features/sign_up.dart';
import 'package:flutter/material.dart';

import '../core/helpers/app_button.dart';
import '../core/helpers/app_form_field.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "sign in",
          style: TextStyle(fontSize: 25, color: AppColors.primaryColor),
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
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Image.asset("assets/images/auth.png", height: 150),
            SizedBox(height: 20),
            Text(
              "Enter your email and \npassword to access your account",
              style: AppTextStyles.kText16Brown,
              textAlign: TextAlign.start,
            ),
            SizedBox(height: 20),
            AppFormField(hintText: "Email"),
            SizedBox(height: 10),
            AppFormField(hintText: "Password", showEyeIcon: true),
            SizedBox(height: 10),
            Text(
              "forget password",
              style: TextStyle(fontSize: 12, color: AppColors.primaryColor),
              textAlign: TextAlign.end,
            ),
            SizedBox(height: 50),
            AppButton(
              text: "sign in",
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => HomePageScreen()),
                );
              },
            ),
            Row(
              mainAxisAlignment: .center,
              children: [
                Text(
                  "Don't have an account?",
                  style: AppTextStyles.kText16Brown.copyWith(fontSize: 14),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => SignUp()),
                    );
                  },
                  child: Text(
                    "sign up ",
                    style: AppTextStyles.kText16Brown.copyWith(
                      fontSize: 14,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
