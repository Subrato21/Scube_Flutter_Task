import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scube_app/constants.dart';

import '../../../models/model.dart'; // your colors/constants

// Main HomeTitle widget
class HomeTitle extends StatefulWidget {
  final Color selectedColor;
  final Color unSelectedColor;
  final Color selectedTextColor;
  final Color unSelectedTextColor;
  final FontWeight fontWeight;
  final double borderRadius;
  final double height;
  final double fontsize;
  final Color borderColor;

  const HomeTitle({
    super.key,
    this.selectedColor = Colors.blue,
    this.unSelectedColor = Colors.transparent,
    this.selectedTextColor = kWhiteColor,
    this.unSelectedTextColor = kDataTypeColor,
    this.fontWeight = FontWeight.w700,
    this.borderRadius = 10,
    this.height = 38,
    this.fontsize = 14,
    this.borderColor = kBorderColor, // outer border color
  });

  @override
  State<HomeTitle> createState() => _HomeTitleState();
}

class _HomeTitleState extends State<HomeTitle> {
  int selectedIndex = 0;

  final List<HomeTitleModel> homeTitleModel = [
    HomeTitleModel(id: "1", name: "Summery"),
    HomeTitleModel(id: "2", name: "SLD"),
    HomeTitleModel(id: "3", name: "Data"),
  ];

  void selectTitle(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height.h,
      width: double.infinity,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.borderRadius.r),
          border: Border.all(color: widget.borderColor),
        ),
        child: Row(
          children: List.generate(
            homeTitleModel.length,
            (index) {
              final bool isSelected = selectedIndex == index;

              return Expanded(
                child: GestureDetector(
                  onTap: () => selectTitle(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? widget.selectedColor
                          : widget.unSelectedColor,
                      borderRadius: BorderRadius.only(
                        topLeft: index == 0
                            ? Radius.circular(widget.borderRadius.r)
                            : Radius.zero,
                        bottomLeft: index == 0
                            ? Radius.circular(widget.borderRadius.r)
                            : Radius.zero,
                        topRight: index == homeTitleModel.length - 1
                            ? Radius.circular(widget.borderRadius.r)
                            : Radius.zero,
                        bottomRight: index == homeTitleModel.length - 1
                            ? Radius.circular(widget.borderRadius.r)
                            : Radius.zero,
                      ),
                    ),
                    child: Text(
                      homeTitleModel[index].name,
                      style: TextStyle(
                        fontSize: widget.fontsize.sp,
                        fontWeight: widget.fontWeight,
                        color: isSelected
                            ? widget.selectedTextColor
                            : widget.unSelectedTextColor,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
