import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scube_app/constants.dart';
import '../../../models/model.dart';

class WeatherTimelineRow extends StatelessWidget {
  final WeatherSlot data;

  const WeatherTimelineRow({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 336.w,
      height: 80.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF2E63F7),
            Color(0xFFB982D9),
          ],
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 135.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: kWhiteColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(8.r),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "${data.temperature}",
                            style: TextStyle(
                              color: kLoginBackground,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "°C",
                            style: TextStyle(
                              color: kLoginBackground,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Module\nTemperature",
                        style: TextStyle(
                          color: kGreyColor,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Image.asset(
                    data.temperatureIcon,
                    width: 33.w,
                    height: 72.h,
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.weatherSpeed,
                      style: TextStyle(
                        color: kWhiteColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Wind Speed & Direction",
                      style: TextStyle(
                        color: Color(0xFFDDE5FF),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    // the divider
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 2.h),
                      child: Image.asset("assets/images/Ellipse.png"),
                    ),
                    Text(
                      data.irradiation,
                      style: TextStyle(
                        color: kWhiteColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Effective Irradiation",
                      style: TextStyle(
                        color: Color(0xFFDDE5FF),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // weather icon
              Image.asset(
                data.weatherIcon,
                width: 57.w,
                height: 48.h,
              )
            ],
          ),
        ],
      ),
    );
  }
}
