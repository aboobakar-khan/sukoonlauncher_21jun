import 'package:hive/hive.dart';

part 'favorite_app.g.dart';

@HiveType(typeId: 8)
class FavoriteApp {
  // Android package names cannot contain a colon, so folder shortcuts can use
  // the existing Hive schema without colliding with installed app favorites.
  static const _folderPrefix = 'folder:';

  static String folderPackageName(String name) =>
      '$_folderPrefix${Uri.encodeComponent(name)}';

  @HiveField(0)
  final String packageName;

  @HiveField(1)
  final String appName;

  @HiveField(2)
  final DateTime addedAt;

  FavoriteApp({
    required this.packageName,
    required this.appName,
    DateTime? addedAt,
  }) : addedAt = addedAt ?? DateTime.now();

  factory FavoriteApp.folder(String name, {DateTime? addedAt}) => FavoriteApp(
    packageName: folderPackageName(name),
    appName: name,
    addedAt: addedAt,
  );

  bool get isFolder => packageName.startsWith(_folderPrefix);

  String? get folderName => isFolder ? appName : null;

  FavoriteApp copyWith({
    String? packageName,
    String? appName,
    DateTime? addedAt,
  }) {
    return FavoriteApp(
      packageName: packageName ?? this.packageName,
      appName: appName ?? this.appName,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}
