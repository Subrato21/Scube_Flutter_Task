import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scube_app/constants.dart';

ThemeData theme() {
  return ThemeData(
    scaffoldBackgroundColor: kBackgroundColor,
    appBarTheme: appBarTheme(),
    textTheme: appTextTheme(),
    inputDecorationTheme: inputDecorationTheme(),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}

InputDecorationTheme inputDecorationTheme() {
  OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    borderSide: BorderSide(
      color: Color(0xFFB9C6D6), // border color
    ),
    borderRadius: BorderRadius.circular(10.r),
  );

  return InputDecorationTheme(
    contentPadding: EdgeInsets.symmetric(horizontal: 42, vertical: 20),
    enabledBorder: outlineInputBorder,
    focusedBorder: outlineInputBorder,
    border: outlineInputBorder,
  );
}

TextTheme appTextTheme() {
  return TextTheme(
    bodyLarge: TextStyle(
      color: kTextColor,
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      fontFamily: 'Inter',
    ),
    bodyMedium: TextStyle(
      color: kTextColor,
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      fontFamily: 'Inter',
    ),
    titleLarge: TextStyle(
      color: kTextColor,
      fontSize: 18.sp,
      fontWeight: FontWeight.w500,
    ),
  );
}

AppBarTheme appBarTheme() {
  return AppBarTheme(
    surfaceTintColor: Colors
        .transparent, //now when we scrool above appbar appbar background will not changed!
    backgroundColor: kWhiteColor,
    elevation: 0,
    centerTitle: true,
    iconTheme: IconThemeData(color: kTitleColor),
    titleTextStyle: TextStyle(
      color: kTitleColor,
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
    ),
  );
}
