// Model for each tab
class HomeTitleModel {
  final String id;
  final String name;

  HomeTitleModel({required this.id, required this.name});
}

// here home page summary data model
class SummaryDataViewModel {
  final String id;
  final String name;
  final String imagePath;
  final String rectangle;
  String status;
  final String data1;
  final String data2;

  SummaryDataViewModel({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.rectangle,
    required this.status,
    required this.data1,
    required this.data2,
  });
}

// here is our weather model

class WeatherSlot {
  final int temperature;
  final String time;
  final String temperatureIcon;
  final String weatherIcon;
  final String irradiation;
  final String weatherSpeed;

  WeatherSlot({
    required this.temperatureIcon,
    required this.weatherIcon,
    required this.temperature,
    required this.time,
    required this.weatherSpeed,
    required this.irradiation,
  });
}
