import 'package:hive_flutter/hive_flutter.dart';

/// Hive shares pending opens and caches open boxes per isolate.
/// Propagate failures so an I/O or type error cannot erase user data.
class HiveBoxManager {
  static Future<Box<T>> get<T>(String name) => Hive.openBox<T>(name);

  static Future<LazyBox<T>> getLazy<T>(String name) =>
      Hive.openLazyBox<T>(name);
}
