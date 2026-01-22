import 'package:flutter/material.dart';
import 'package:scube_app/screens/first_page/components/body.dart';

import '../../components/icon_button_with_counter.dart';
import '../splash/splash_screen.dart';

class FirstPageScreen extends StatelessWidget {
  const FirstPageScreen({super.key});

  static String routeName = "/first_page";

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
          "1st Page",
          style: TextStyle(),
        ),
        actions: [
          IconButtonWithCounter(
            svgSrc: "assets/icons/bell_icon.png",
            numOfItems: 1,
            onTap: () {},
          )
        ],
      ),
      body: Body(),
    );
  }
}
