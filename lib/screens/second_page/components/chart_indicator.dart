import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../constants.dart';

class ChartIndicator extends StatelessWidget {
  const ChartIndicator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150.h,
      width: 150.w,
      child: CircularPercentIndicator(
        radius: 75,
        percent: 0.7,
        lineWidth: 20,
        progressColor: kChartProgressColor,
        center: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Total Power\n',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: kTextColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
              TextSpan(
                text: '5.53 kW',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: kTextColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
