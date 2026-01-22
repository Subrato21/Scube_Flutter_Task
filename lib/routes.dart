import 'package:flutter/material.dart';
import 'package:scube_app/screens/first_page/first_page_screen.dart';
import 'package:scube_app/screens/second_page/second_page_screen.dart';
import 'package:scube_app/screens/splash/splash_screen.dart';

// We use name route
// ALl our routes will be here
final Map<String, WidgetBuilder> routes = {
  //Route Name ("/splash")  →  WidgetBuilder (function that makes SplashScreen)
  // Using SplashScreen.routeName instead of "/splash" makes code less error-prone.
  SplashScreen.routeName: (context) => SplashScreen(),
  SecondPageScreen.routeName: (context) => SecondPageScreen(),
  FirstPageScreen.routeName: (context) => FirstPageScreen(),
};
