import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants.dart';
import 'chart_indicator.dart';
import 'home_subtitle.dart';
import 'home_title.dart';
import 'summery_screen.dart';

class HomeMiddleDashboard extends StatelessWidget {
  const HomeMiddleDashboard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Container(
        width: double.infinity,
        height: 537.h,
        decoration: BoxDecoration(
          color: kWhiteColor,
          border: Border.all(color: kBorderColor),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            HomeTitle(),
            //here Electricity title
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Text(
                "Electricity",
                style: TextStyle(
                  color: kDividerColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // Divider line
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Divider(
                thickness: 2,
                color: kDividerColor,
              ),
            ),
            //here is the chart
            ChartIndicator(),
            //here is the home subtitle
            HomeSubtitle(),
            // Divider line
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Divider(
                thickness: 2,
                color: kDividerColor,
              ),
            ),
            SizedBox(height: 10.h),
            // here is the data summary
            SummeryScreen(),
          ],
        ),
      ),
    );
  }
}
