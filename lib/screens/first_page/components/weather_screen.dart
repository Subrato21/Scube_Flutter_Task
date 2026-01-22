import 'dart:async';
import 'package:flutter/material.dart';

import '../../../models/model.dart';
import 'weather_timeline_row.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  int currentIndex = 0;
  late Timer timer;

  final List<WeatherSlot> data = [
    WeatherSlot(
      temperature: 17,
      time: "11:00 am - 12:00 pm",
      temperatureIcon: "assets/images/17 temp icon.png",
      weatherIcon: "assets/images/17 weather icon.png",
      weatherSpeed: "26 MPH / NW",
      irradiation: "15.20 w/m²",
    ),
    WeatherSlot(
      temperature: 30,
      time: "12:00 pm - 01:00 pm",
      temperatureIcon: "assets/images/30 temp icon.png",
      weatherIcon: "assets/images/30 weather icon.png",
      weatherSpeed: "26 MPH / NW",
      irradiation: "15.20 w/m²",
    ),
    WeatherSlot(
      temperature: 19,
      time: "02:30 pm - 03:30 pm",
      temperatureIcon: "assets/images/19 temp icon.png",
      weatherIcon: "assets/images/19 weather icon.png",
      weatherSpeed: "26 MPH / NW",
      irradiation: "15.20 w/m²",
    ),
  ];

  @override
  void initState() {
    super.initState();

    ///  Card changes every 3 second
    timer = Timer.periodic(const Duration(seconds: 3), (_) {
      setState(() {
        currentIndex = (currentIndex + 1) % data.length;
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 800),
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      child: WeatherTimelineRow(
        key: ValueKey(currentIndex),
        data: data[currentIndex],
      ),
    );
  }
}
