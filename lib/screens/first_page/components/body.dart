import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scube_app/screens/first_page/components/weather_screen.dart';
import 'package:scube_app/screens/second_page/second_page_screen.dart';

import '../../../components/navigation_banner_title.dart';
import 'bottom_content.dart';
import 'middle_content.dart';
import 'upper_bottom_content.dart';
import 'upper_content.dart';

class Body extends StatefulWidget {
  const Body({super.key});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              //here page navigation banner
              SizedBox(height: 12.h),
              NavigationBannerTitle(
                text: "2nd Page Navigate",
                onTap: () {
                  Navigator.pushNamed(context, SecondPageScreen.routeName);
                },
              ),
              // here is the Upper Content
              SizedBox(height: 12.h),
              UpperContent(),
              // here is the weather content
              SizedBox(height: 12.h),
              WeatherScreen(),
              // here is the Middle Content
              SizedBox(height: 12.h),
              MiddleContent(),
              // here is the upper bottom content
              SizedBox(height: 12.h),
              UpperBottomContent(),
              // here is the bottom content
              SizedBox(height: 12.h),
              BottomContent(),
              SizedBox(height: 12.h),
              BottomContent(),
            ],
          ),
        ),
      ),
    );
  }
}
