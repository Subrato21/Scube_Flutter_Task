import 'package:flutter/material.dart';
import 'package:scube_app/screens/second_page/components/body.dart';
import 'package:scube_app/components/icon_button_with_counter.dart';
import 'package:scube_app/screens/splash/splash_screen.dart';

class SecondPageScreen extends StatelessWidget {
  const SecondPageScreen({super.key});

  static String routeName = "/second_page";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, SplashScreen.routeName);
          },
          icon: Image.asset("assets/icons/back.png"),
        ),
        title: Text(
          "2nd Page",
          style: TextStyle(),
        ),
        actions: [
          IconButtonWithCounter(
            svgSrc: "assets/icons/bell_icon.png",
            numOfItems: 2,
            onTap: () {},
          )
        ],
      ),
      body: Body(),
    );
  }
}
