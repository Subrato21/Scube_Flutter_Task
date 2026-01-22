import 'package:flutter/material.dart';

import '../../../constants.dart';
import 'text_box_format.dart';

class UpperContent extends StatelessWidget {
  const UpperContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        TextBoxFormat(
          width: 107,
          height: 37,
          icon: "assets/images/green flash.png",
          title: "10000 kW",
          titleFontSize: 12,
          titleFontWeight: FontWeight.w600,
          subtitle: "Live AC Power",
          subtitleFontWeight: FontWeight.w400,
          subtitleFontSize: 9,
          subtitleColor: kGreyColor,
        ),
        TextBoxFormat(
          width: 107,
          height: 37,
          icon: "assets/images/Plant Generation.png",
          title: "82.58 %",
          titleFontSize: 12,
          titleFontWeight: FontWeight.w600,
          subtitle: "Plant Generation",
          subtitleFontWeight: FontWeight.w400,
          subtitleFontSize: 9,
          subtitleColor: kGreyColor,
        ),
        TextBoxFormat(
          width: 107,
          height: 37,
          icon: "assets/images/Live PR.png",
          title: "85.61 % kW",
          titleFontSize: 12,
          titleFontWeight: FontWeight.w600,
          subtitle: "Live PR",
          subtitleFontWeight: FontWeight.w400,
          subtitleFontSize: 9,
          subtitleColor: kGreyColor,
        ),
        TextBoxFormat(
          width: 107,
          height: 37,
          icon: "assets/images/Cumulative PR.png",
          title: "27.58 %",
          titleFontSize: 12,
          titleFontWeight: FontWeight.w600,
          subtitle: "Cumulative PR",
          subtitleFontWeight: FontWeight.w400,
          subtitleFontSize: 9,
          subtitleColor: kGreyColor,
        ),
        TextBoxFormat(
          width: 107,
          height: 37,
          icon: "assets/images/Return PV(Till Today).png",
          title: "10000 ৳",
          titleFontSize: 12,
          titleFontWeight: FontWeight.w600,
          subtitle: "Return PV(Till Today)",
          subtitleFontWeight: FontWeight.w400,
          subtitleFontSize: 7,
          subtitleColor: kGreyColor,
        ),
        TextBoxFormat(
          width: 107,
          height: 37,
          icon: "assets/images/Total Energy.png",
          title: "10000 kWh",
          titleFontSize: 12,
          titleFontWeight: FontWeight.w600,
          subtitle: "Total Energy",
          subtitleFontWeight: FontWeight.w400,
          subtitleFontSize: 9,
          subtitleColor: kGreyColor,
        ),
      ],
    );
  }
}
