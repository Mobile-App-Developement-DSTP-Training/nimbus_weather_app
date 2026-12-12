import 'package:flutter/material.dart';

class RegionFilter extends StatefulWidget {
  const RegionFilter({super.key});

  @override
  State<RegionFilter> createState() => _RegionFilterState();
}

class _RegionFilterState extends State<RegionFilter> {
  String selectedRegion = 'All';

  final List<String> regions = [
    'All',
    'Asia',
    'Europe',
    'Africa',
    'America',
    'Oceania',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: regions.map((region) {
          bool isSelected = selectedRegion == region;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedRegion = region;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? Colors.blue : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? Colors.blue : Colors.grey.shade300,
                ),
              ),
              child: Text(
                region,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontSize: 13,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}