import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scube_app/constants.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.name,
    required this.imagePath,
    required this.onTap,
  });

  final String name;
  final String imagePath;
  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 148.w,
        height: 42.h,
        decoration: BoxDecoration(
          color: kWhiteColor,
          border: Border.all(color: kBorderColor),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            SizedBox(width: 12.w),
            Image.asset(
              imagePath,
              width: 24,
              height: 24,
            ),
            SizedBox(width: 8.w), // spacing between icon and text
            Text(
              name,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
