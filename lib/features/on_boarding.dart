import 'package:day_3/core/helpers/app_button.dart';
import 'package:day_3/core/helpers/app_text_styles.dart';
import 'package:day_3/core/helpers/outline_app_button.dart';
import 'package:day_3/features/login.dart';
import 'package:day_3/features/sign_up.dart';
import 'package:flutter/material.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Image.asset("assets/images/on_boarding.png", height: 300),
              SizedBox(height: 30),
              Text(
                "Welcome to our app",
                style: AppTextStyles.kText20Brown,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Text(
                "Shop online and get groceries \ndelivered from stores to your home \nin as fast as 1 hour .",
                style: AppTextStyles.kText16Brown,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              AppButton(
                text: "sign up",
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => SignUp()),
                  );
                },
              ),
              SizedBox(height: 10),
              OutlineAppButton(
                text: "sign in",
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
