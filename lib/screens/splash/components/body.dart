import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scube_app/constants.dart';

import 'login_splash_content.dart';

class Body extends StatefulWidget {
  const Body({super.key});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  bool _showLoginBox = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _showLoginBox = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          SizedBox(height: 80.h),
          //here is the logo
          Image.asset("assets/icons/Login.png"),
          SizedBox(height: 20.h),
          // here is the title
          Text.rich(
            TextSpan(
              text: "SCUBE\n",
              style: TextStyle(
                color: kWhiteColor,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
              children: [
                TextSpan(
                  text: "Control & Monitoring System",
                  style: TextStyle(
                      color: kWhiteColor,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          Spacer(),
          // for the animations effect
          AnimatedSlide(
            offset: _showLoginBox ? Offset.zero : const Offset(0, 1),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOutCubic,
            child: AnimatedOpacity(
              opacity: _showLoginBox ? 1 : 0,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              child: const LoginSplashContent(),
            ),
          ),
        ],
      ),
    );
  }
}
