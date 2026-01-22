import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scube_app/constants.dart';

import '../../../models/model.dart';

class HomeDataTile extends StatelessWidget {
  final SummaryDataViewModel summery;
  final VoidCallback? onTap;

  const HomeDataTile({
    super.key,
    required this.summery,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = summery.status.toLowerCase() == "active";

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 288.w,
        height: 71.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: kSummerDataTileBackground,
          border: Border.all(color: kBorderColor),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              summery.imagePath,
              width: 24.w,
              height: 24.h,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        summery.rectangle,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        summery.name,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: kTitleColor,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        "(${summery.status})",
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                          color:
                              isActive ? kLoginBackground : Color(0xFFDF2222),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Data 1 : ${summery.data1}",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: kTitleColor,
                    ),
                  ),
                  Text(
                    "Data 2 : ${summery.data2}",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: kTitleColor,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 20.r,
              color: kGreyColor,
            ),
          ],
        ),
      ),
    );
  }
}
