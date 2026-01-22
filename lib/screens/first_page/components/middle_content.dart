import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants.dart';
import 'line_text_style.dart';

class MiddleContent extends StatelessWidget {
  const MiddleContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 336.w,
      height: 191.h,
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(width: 90.w),
                Text(
                  "Yesterday’s Data",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  "Today’s Data",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                )
              ],
            ),
          ),
          Divider(
            height: 2.h,
            color: kDividerColor,
          ),
          LineTextStyle(
            title: "AC Max Power",
            yData: "1636.50 kW",
            tData: "2121.88 kW",
          ),
          LineTextStyle(
            title: "Net Energy",
            yData: "6439.16 kWh",
            tData: "4875.77 kWh",
            backgroundColor: Color(0xFFEEF3F9),
          ),
          LineTextStyle(
            title: "Specific Yield",
            yData: "1.25 kWh/kWp",
            tData: "0.94 kWh/kWp",
          ),
          LineTextStyle(
            title: "Net Energy",
            yData: "6439.16 kWh",
            tData: "4875.77 kWh",
            backgroundColor: Color(0xFFEEF3F9),
          ),
          LineTextStyle(
            title: "Specific Yield",
            yData: "1.25 kWh/kWp",
            tData: "0.94 kWh/kWp",
          ),
        ],
      ),
    );
  }
}
