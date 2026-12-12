import 'package:get/get.dart';

import 'package:nimbus_weather_app/view/screens/main_screen/bottom_nav_screen/Favorites_Screen.dart';
import 'package:nimbus_weather_app/view/screens/main_screen/bottom_nav_screen/expoler_screen.dart';
import 'package:nimbus_weather_app/view/screens/main_screen/bottom_nav_screen/profile_screen.dart';

class BottomNavController extends GetxController {
  RxInt selectIndex = 0.obs;

  void onItemTapped(int index) {
    selectIndex.value = index;
  }

  List get listofscreens => [
    ExploreScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];
}