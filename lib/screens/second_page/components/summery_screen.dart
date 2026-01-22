import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../models/model.dart';
import 'home_data_tile.dart';

class SummeryScreen extends StatefulWidget {
  const SummeryScreen({super.key});

  @override
  State<SummeryScreen> createState() => _SummeryScreenState();
}

class _SummeryScreenState extends State<SummeryScreen> {
  // here our demo Summerdata
  List<SummaryDataViewModel> summeryData = [
    SummaryDataViewModel(
      id: "1",
      name: "Data View",
      imagePath: "assets/icons/data_type_1.png",
      rectangle: "assets/icons/Rectangle_blue.png",
      status: "Active",
      data1: "55505.63",
      data2: "58805.63",
    ),
    SummaryDataViewModel(
      id: "2",
      name: "Data Type 2",
      imagePath: "assets/icons/data_type_2.png",
      rectangle: "assets/icons/Rectangle_orange.png",
      status: "Active",
      data1: "55505.63",
      data2: "58805.63",
    ),
    SummaryDataViewModel(
      id: "3",
      name: "Data Type 3",
      imagePath: "assets/icons/data_type_3.png",
      rectangle: "assets/icons/Rectangle_blue.png",
      status: "Inactive",
      data1: "55505.63",
      data2: "58805.63",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 288.w,
      height: 229.h,
      child: ListView.separated(
        itemCount: summeryData.length,
        separatorBuilder: (context, index) => SizedBox(height: 8.h),
        itemBuilder: (context, index) {
          final summery = summeryData[index];
          return HomeDataTile(
            summery: summery,
            onTap: () {},
          );
        },
      ),
    );
  }
}
