import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants.dart';
import 'text_box_format.dart';

class UpperBottomContent extends StatelessWidget {
  const UpperBottomContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 336.w,
      height: 160.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 34.h,
            decoration: BoxDecoration(
                color: kWhiteColor, borderRadius: BorderRadius.circular(4.r)),
            child: Row(
              children: [
                Row(
                  children: [
                    SizedBox(width: 4.w),
                    Image.asset(
                      "assets/icons/Total Num of PV Module.png",
                      width: 22,
                      height: 22,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      "Total Num of PV Module ",
                      style: TextStyle(
                        color: kTitleColor,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                Text(
                  " :   6372 pcs. (585 Wp each)",
                  style: TextStyle(
                    color: kTitleColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              TextBoxFormat(
                icon: "assets/icons/Total AC Capacity.png",
                title: "Total AC Capacity",
                titleFontSize: 10,
                subtitle: "3000 KW",
                subtitleFontSize: 10,
                subtitleFontWeight: FontWeight.w700,
              ),
              SizedBox(width: 8.w),
              TextBoxFormat(
                icon: "assets/icons/Total AC Capacity.png",
                title: "Total DC Capacity",
                titleFontSize: 10,
                subtitle: "3.727 MWp",
                subtitleFontSize: 10,
                subtitleFontWeight: FontWeight.w700,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              TextBoxFormat(
                icon: "assets/icons/Date of Commissioning.png",
                title: "Date of Commissioning",
                titleFontSize: 10,
                subtitle: "17/07/2024",
                subtitleFontSize: 10,
                subtitleFontWeight: FontWeight.w700,
              ),
              SizedBox(width: 8.w),
              TextBoxFormat(
                icon: "assets/icons/Number of Inverter.png",
                title: "Number of Inverter",
                titleFontSize: 10,
                subtitle: "30",
                subtitleFontSize: 10,
                subtitleFontWeight: FontWeight.w700,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              TextBoxFormat(
                icon: "assets/icons/Total AC Capacity.png",
                title: "Total AC Capacity",
                titleFontSize: 10,
                subtitle: "3000 KW",
                subtitleFontSize: 10,
                subtitleFontWeight: FontWeight.w700,
              ),
              SizedBox(width: 8.w),
              TextBoxFormat(
                icon: "assets/icons/Total AC Capacity.png",
                title: "Total DC Capacity",
                titleFontSize: 10,
                subtitle: "3.727 MWp",
                subtitleFontSize: 10,
                subtitleFontWeight: FontWeight.w700,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
