import 'package:localstorage/localstorage.dart';

class LocalStorageHelper {
  static final LocalStorageHelper _instance = LocalStorageHelper._internal();
  factory LocalStorageHelper() => _instance;

  LocalStorageHelper._internal();

  Future<void> setData(String key, dynamic value) async {
    localStorage.setItem(key, value);
  }

  dynamic getData(String key) {
    return localStorage.getItem(key);
  }

  Future<void> removeData(String key) async {
    localStorage.removeItem(key);
  }

  Future<void> clearAll() async {
    localStorage.clear();
  }
}
