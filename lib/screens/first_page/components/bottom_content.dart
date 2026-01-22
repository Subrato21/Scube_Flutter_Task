import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants.dart';
import 'text_box_format.dart';

class BottomContent extends StatelessWidget {
  const BottomContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 336.w,
      height: 103.h,
      decoration: BoxDecoration(
        color: kWhiteColor,
        border: Border.all(
          color: kFirstPageBorderColor,
        ),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Padding(
              padding: EdgeInsets.all(4.0.r),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "LT_01",
                    style: TextStyle(
                      color: kTitleColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 12.sp,
                    ),
                  ),
                  Row(
                    children: [
                      Image.asset("assets/icons/flash 3.png"),
                      SizedBox(width: 6.w),
                      Text(
                        "495.505 kWp / 440 kW",
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0684D9),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Divider(
            height: 2,
            color: kDividerColor,
          ),
          Row(
            children: [
              TextBoxFormat(
                icon: "assets/icons/flash.png",
                imageWidth: 26,
                imageHeight: 26,
                title: "Lifetime Energy",
                subtitle: "352.96 MWh",
              ),
              TextBoxFormat(
                icon: "assets/icons/flash timer.png",
                imageWidth: 26,
                imageHeight: 26,
                title: "Today Energy",
                subtitle: "273.69 kWh",
              ),
            ],
          ),
          Row(
            children: [
              TextBoxFormat(
                icon: "assets/icons/flash 2.png",
                imageWidth: 26,
                imageHeight: 26,
                title: "Prev. Meter Energy",
                subtitle: "0.00 MWh",
              ),
              TextBoxFormat(
                icon: "assets/icons/flash timer 2.png",
                imageWidth: 26,
                imageHeight: 26,
                title: "Live Power",
                subtitle: "352.96 MWh",
              ),
            ],
          ),
        ],
      ),
    );
  }
}
