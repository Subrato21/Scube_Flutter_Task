import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';

class NavigationBannerTitle extends StatelessWidget {
  const NavigationBannerTitle({
    super.key,
    required this.text,
    this.onTap,
  });

  final String text;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 336.w,
      height: 32.h,
      decoration: BoxDecoration(
        border: Border.all(color: kNavigationBannerColor, width: 1),
        color: kNavigationBannerColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                color: kWhiteColor,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
            SizedBox(width: 12),
            Image.asset(
              "assets/icons/right.png",
              color: kWhiteColor,
            ),
          ],
        ),
      ),
    );
  }
}
