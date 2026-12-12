
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:nimbus_weather_app/view/components/region_filter.dart';
import 'package:nimbus_weather_app/controller/expoler_controller.dart';

class ExploreScreen extends StatelessWidget {
  ExploreScreen({super.key});

  final expolerController = Get.put(ExpolerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Good Evening',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Demo Student',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 52,
                    width: 52,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      'DS',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              TextField(
                decoration: InputDecoration(
                  hintText: 'Search cities or countries',
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const RegionFilter(),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Cities',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  Obx(
                        () => Text(
                      '${expolerController.cities.length} Results',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // City ListView.builder
              Obx(() {
                return expolerController.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: expolerController.cities.length + 1,
                        itemBuilder: (context, index) {
                          // Load more section
                          if (index == expolerController.cities.length) {
                            return Obx(() {
                              if (!expolerController.hasMore.value) {
                                return const SizedBox(height: 10);
                              }
                              return Padding(
                                padding: const EdgeInsets.only(
                                    top: 4, bottom: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed:
                                        expolerController.isLoadingMore.value
                                            ? null
                                            : () =>
                                                expolerController.loadMore(),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          const Color(0xFFE5EDFF),
                                      foregroundColor:
                                          const Color(0xFF3675FF),
                                      disabledBackgroundColor:
                                          const Color(0xFFE5EDFF),
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 15),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(15),
                                      ),
                                    ),
                                    child: expolerController
                                            .isLoadingMore.value
                                        ? const SizedBox(
                                            height: 18,
                                            width: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.5,
                                              color: Color(0xFF3675FF),
                                            ),
                                          )
                                        : const Text(
                                            'Load more',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  ),
                                ),
                              );
                            });
                          }

                          final city = expolerController.cities[index];

                          return _buildCityCard(
                            city: city.name,
                            country: city.country,
                            region: city.region,
                            temperature: '${city.weather.temperatureC}°',
                            icon: city.weather.condition.icon,
                          );
                        },
                      );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCityCard({
    required String city,
    required String country,
    required String region,
    required String temperature,
    required String icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFE8EEFF),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: SvgPicture.network(
              icon,
              height: 24,
              width: 24,
              fit: BoxFit.contain,
              placeholderBuilder: (context) =>
              const Icon(Icons.cloud, color: Colors.blue),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  city,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172747),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$country · $region',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.blueGrey,
                  ),
                ),
              ],
            ),
          ),

          Text(
            temperature,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172747),
            ),
          ),
        ],
      ),
    );
  }
}
