import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'categories_card.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    //here is our demo model data
    final List<Map<String, dynamic>> categories = [
      {"name": "Analysis Pro", "imagePath": "assets/icons/Analysis_Pro.png"},
      {"name": "G. Generator", "imagePath": "assets/icons/generator.png"},
      {"name": "Plant Summery", "imagePath": "assets/icons/Plant_Summery.png"},
      {"name": "Natural Gas", "imagePath": "assets/icons/Natural_Gas.png"},
      {"name": "D. Generator", "imagePath": "assets/icons/generator.png"},
      {"name": "Water Process", "imagePath": "assets/icons/Water_Process.png"},
    ];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: GridView.builder(
        shrinkWrap: true,
        itemCount: categories.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12.h,
          crossAxisSpacing: 12.w,
          childAspectRatio: 3.5, // controls width/height ratio
        ),
        itemBuilder: (context, index) {
          return CategoryCard(
            name: categories[index]["name"],
            imagePath: categories[index]["imagePath"],
            onTap: () {},
          );
        },
      ),
    );
  }
}
