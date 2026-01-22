import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scube_app/screens/first_page/first_page_screen.dart';
import 'package:scube_app/screens/second_page/components/categories.dart';

import '../../../components/navigation_banner_title.dart';
import 'home_middle_dashboard.dart';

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
              SizedBox(height: 12.h),
              //here page navigation banner
              NavigationBannerTitle(
                text: "1st Page Navigate",
                onTap: () {
                  Navigator.pushNamed(context, FirstPageScreen.routeName);
                },
              ),
              SizedBox(height: 12.h),
              // here is our middle dasboard
              HomeMiddleDashboard(),
              SizedBox(height: 12.h),
              //here is bottom the category
              Categories(),
            ],
          ),
        ),
      ),
    );
  }
}
