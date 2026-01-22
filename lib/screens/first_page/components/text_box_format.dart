import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants.dart';

class TextBoxFormat extends StatelessWidget {
  const TextBoxFormat({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.titleFontWeight = FontWeight.w400,
    this.subtitleFontWeight = FontWeight.w600,
    this.titleFontSize = 8,
    this.subtitleFontSize = 10,
    this.imageWidth = 22,
    this.imageHeight = 22,
    this.width = 164,
    this.height = 34,
    this.titleColor = kTitleColor,
    this.subtitleColor = kTitleColor,
  });

  final String icon;
  final String title;
  final String subtitle;
  final FontWeight titleFontWeight;
  final FontWeight subtitleFontWeight;
  final double titleFontSize;
  final double subtitleFontSize;
  final double imageWidth;
  final double imageHeight;
  final double width;
  final double height;
  final Color titleColor;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width.w,
      height: height.h,
      decoration: BoxDecoration(
          color: kWhiteColor, borderRadius: BorderRadius.circular(4.r)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: 6.w),
          Image.asset(
            icon,
            width: imageWidth.w,
            height: imageHeight.h,
          ),
          SizedBox(width: 2.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: titleColor,
                  fontSize: titleFontSize.sp,
                  fontWeight: titleFontWeight,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  color: subtitleColor,
                  fontSize: subtitleFontSize.sp,
                  fontWeight: subtitleFontWeight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
