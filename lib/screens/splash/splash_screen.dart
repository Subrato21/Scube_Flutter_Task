import 'package:flutter/material.dart';
import 'package:scube_app/constants.dart';
import 'package:scube_app/screens/splash/components/body.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static String routeName = "/splash";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kLoginBackground,
      body: Body(),
    );
  }
}
