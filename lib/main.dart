import 'package:flutter/material.dart';
import 'package:glazely/constants/routes.dart';
import 'package:glazely/donuts_details/view/details_screen.dart';
import 'package:glazely/home/succsses_operation_screen.dart';
import 'package:glazely/home/view/home_screen.dart';
import 'package:glazely/onboarding/view/onboarding_screen.dart';
import 'package:glazely/product_catalog/view/product_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        Routes.homeScreen: (context) => HomeScreen(),
        Routes.onBoarding:(context)=> OnboardingScreen(),
        Routes.products:(context)=>ProductScreen(),
        Routes.details:(context)=>DetailsScreen(),
        Routes.succsessScreen:(context)=>SuccssesOperationScreen(),
      },
      initialRoute: Routes.onBoarding,
    );
  }
}
