import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants.dart';

class LineTextStyle extends StatelessWidget {
  const LineTextStyle({
    super.key,
    required this.title,
    required this.yData,
    required this.tData,
    this.backgroundColor = kWhiteColor,
  });
  final String title;
  final String yData;
  final String tData;
  final Color backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 31.h,
      color: backgroundColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
            Text(
              yData,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              tData,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
