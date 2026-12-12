import 'package:get/get.dart';
import 'package:nimbus_weather_app/model/get_cities_model.dart';
import '../services/api-services/api_endpoints.dart';
import '../services/api-services/api_services.dart';

class ExpolerController extends GetxController {
  // Loading states
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;

  // List of cities fetched from API
  final RxList<Cities> cities = <Cities>[].obs;

  // Pagination parameters
  int _currentPage = 1;
  final int _limit = 4;
  final RxBool hasMore = true.obs;

  @override
  void onInit() {
    super.onInit();
    _fetchCities(page: _currentPage, limit: _limit);
  }

  // Internal method to fetch a page of cities
  Future<void> _fetchCities({required int page, required int limit}) async {
    isLoading.value = true;
    try {
      final response = await ApiServices().getMethod(
        ApiEndpoints.getCitiesUrl(page, limit),
      );
      final GetCitiesModel model = getCitiesModelFromJson(response);
      // If no data returned, mark end of pagination
      if (model.data.isEmpty) {
        hasMore.value = false;
      } else {
        cities.addAll(model.data);
        // When the fetched batch is smaller than limit, there is no more data
        if (model.data.length < limit) {
          hasMore.value = false;
        }
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Public method called from UI to load next page
  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value) return;
    isLoadingMore.value = true;
    final int nextPage = _currentPage + 1;
    try {
      final response = await ApiServices().getMethod(
        ApiEndpoints.getCitiesUrl(nextPage, _limit),
      );
      final GetCitiesModel model = getCitiesModelFromJson(response);
      if (model.data.isEmpty) {
        hasMore.value = false;
      } else {
        cities.addAll(model.data);
        _currentPage = nextPage;
        if (model.data.length < _limit) {
          hasMore.value = false;
        }
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoadingMore.value = false;
    }
  }
}
