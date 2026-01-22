import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IconButtonWithCounter extends StatelessWidget {
  const IconButtonWithCounter({
    super.key,
    required this.svgSrc,
    this.numOfItems = 0,
    required this.onTap,
  });

  final String svgSrc;
  final int numOfItems;
  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip
            .none, // meaning Children can go outside the Stack box and still be visible.
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            height: 46.w,
            width: 46.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: Image.asset(svgSrc),
          ),
          if (numOfItems != 0)
            Positioned(
              right: 15,
              top: 11,
              child: Container(
                width: 9.w,
                height: 9.h,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    "$numOfItems",
                    style: TextStyle(
                      fontSize: 9.sp,
                      height: 1,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
