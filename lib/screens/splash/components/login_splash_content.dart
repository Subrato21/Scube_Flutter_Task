import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scube_app/screens/first_page/first_page_screen.dart';

import '../../../components/my_button.dart';
import '../../../constants.dart';

class LoginSplashContent extends StatelessWidget {
  const LoginSplashContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 464.h,
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 36.h),
            Text(
              "Login",
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 24.h),

            // here is the email field
            buildUsernameFormField(),
            SizedBox(height: 12.h),

            // here is the password field
            buildPasswordFormField(),
            //here forget password
            SizedBox(height: 12.h),
            Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: () {},
                child: Text(
                  "Forget password?",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: kGreyColor,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            // here is the login button
            MyButton(
              text: 'Login',
              fontSize: 18.sp,
              onTap: () {
                Navigator.pushNamed(context, FirstPageScreen.routeName);
              },
            ),
            SizedBox(height: 12.sp),
            // here don't have a account + register now
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don’t have any account?",
                  style: TextStyle(fontSize: 12.sp),
                ),
                SizedBox(width: 5.w),
                InkWell(
                  onTap: () {},
                  child: Text(
                    "Register Now",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: kLoginBackground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  TextFormField buildUsernameFormField() {
    return TextFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: "Username",
        hintStyle: TextStyle(
          color: kGreyColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  TextFormField buildPasswordFormField() {
    return TextFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        suffixIcon: Image.asset("assets/icons/eye_icon.png"),
        hintText: "Password",
        hintStyle: TextStyle(
          color: kGreyColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
