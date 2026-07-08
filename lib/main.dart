import 'package:day_3/features/categories.dart';
import 'package:day_3/features/home_nav.dart';
import 'package:day_3/features/home_page_screen.dart';
import 'package:day_3/features/login.dart';
import 'package:day_3/features/on_boarding.dart';
import 'package:day_3/features/sign_up.dart';
import 'package:flutter/material.dart';
import 'features/cart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const HomeNav(),
    );
  }
}
