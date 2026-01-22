import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants.dart';

class HomeSubtitle extends StatefulWidget {
  const HomeSubtitle({super.key});

  @override
  State<HomeSubtitle> createState() => _HomeSubtitleState();
}

class _HomeSubtitleState extends State<HomeSubtitle> {
  int selectedIndex = 0;

  void selectTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.r),
      child: Container(
        width: double.infinity,
        height: 32.h,
        decoration: BoxDecoration(
          color: const Color(0xFFE9EFF5),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            _tabItem(
              title: 'Source',
              isSelected: selectedIndex == 0,
              onTap: () => selectTab(0),
            ),
            _tabItem(
              title: 'Load',
              isSelected: selectedIndex == 1,
              onTap: () => selectTab(1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabItem({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? kDataAColor : Colors.transparent,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : kDataTypeColor,
            ),
          ),
        ),
      ),
    );
  }
}
