
import 'package:get_storage/get_storage.dart';

class LocalStorage {
  static final GetStorage box = GetStorage();

  static String saveData({
    required String key,
    required String dataToSave,
  }) {
    box.write(key, dataToSave);
    return key;
  }

  static String getData({required String key}) {
    return box.read(key) ?? "";
  }
}
