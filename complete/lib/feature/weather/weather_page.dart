import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'weather_controller.dart';

class WeatherPage extends StatelessWidget {
  final WeatherController controller = Get.put(WeatherController());
  final TextEditingController cityController = TextEditingController();

  WeatherPage({super.key});

  String getWeatherIcon(String main) {
    switch (main.toLowerCase()) {
      case 'rain':
        return '🌧️';
      case 'clouds':
        return '☁️';
      case 'clear':
        return '☀️';
      case 'snow':
        return '❄️';
      case 'thunderstorm':
        return '⛈️';
      default:
        return '🌈';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF87CEFA), // light blue
      appBar: AppBar(
        title: const Text('Weather-App by Nikesh'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 🔍 Search
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: 'Enter city name',
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.8),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    if (cityController.text.trim().isNotEmpty) {
                      controller.searchCity(cityController.text.trim());
                      FocusScope.of(context).unfocus();
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 30),

            // 🌤️ Current Weather
            Obx(() {
              return controller.temperature.value == ''
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            getWeatherIcon(controller.weatherMain.value),
                            style: const TextStyle(fontSize: 60),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            controller.city.value,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${controller.temperature}°C',
                            style: const TextStyle(
                              fontSize: 52,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            controller.description.value.capitalizeFirst ?? '',
                            style: const TextStyle(
                              fontSize: 22,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    );
            }),
            const SizedBox(height: 30),

            // 📅 Forecast
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '5-Day Forecast',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Obx(() {
              return controller.forecast.isEmpty
                  ? const SizedBox(
                      height: 100,
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
                    )
                  : SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.forecast.length,
                        itemBuilder: (context, index) {
                          final item = controller.forecast[index];
                          final date = DateFormat('E').format(
                            DateTime.parse(item['date']),
                          ); // Mon, Tue, etc.
                          final icon = getWeatherIcon(item['main']);
                          final temp = item['temp'].round().toString();

                          return Container(
                            width: 100,
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.8),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  date,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  icon,
                                  style: const TextStyle(fontSize: 30),
                                ),
                                Text(
                                  '$temp°C',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
            }),
          ],
        ),
      ),
    );
  }
}
