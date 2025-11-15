import 'package:shared_preferences/shared_preferences.dart';
part 'cache_service_imp.dart';

enum CacheKeys {
  locale,
  theme,
  user,
  config,
  isDarkTheme,
  favoriteAzkarIds,
  onboardingCompleted,
}

extension CacheKeysX on CacheKeys {
  String get key => name;
}

abstract interface class CacheService {
  /// Store a key-value pair in the cache
  Future<void> put(String key, String value);

  /// Retrieve a value by key from the cache
  String? get(String key);

  /// Check if a key exists in the cache
  Future<bool> containsKey(String key);

  /// Remove a key-value pair from the cache
  Future<void> remove(String key);

  /// Clear all cached data
  Future<void> clear();

  /// Get all keys from the cache
  Future<List<String>> getAllKeys();

  /// Get all key-value pairs from the cache
  Future<Map<String, String>> getAll();

  /// Store multiple key-value pairs at once
  Future<void> putAll(Map<String, String> data);

  /// Remove multiple keys at once
  Future<void> removeAll(List<String> keys);

  /// Persist whether the theme is dark.
  Future<void> setThemeIsDark(bool isDark);

  /// Read whether the theme is dark.
  bool? isDarkTheme();

  /// Persist the full list of favorite Azkar ids.
  Future<void> saveFavoriteAzkarIds(List<String> ids);

  /// Read all favorite Azkar ids.
  List<String> getFavoriteAzkarIds();

  /// Add a single Azkar id to favorites.
  Future<void> addFavoriteAzkarId(String id);

  /// Remove a single Azkar id from favorites.
  Future<void> removeFavoriteAzkarId(String id);

  /// Check if Azkar id already in favorites.
  bool isFavoriteAzkarId(String id);

  /// Persist whether onboarding has been completed.
  Future<void> setOnboardingCompleted(bool completed);

  /// Read whether onboarding has been completed.
  bool isOnboardingCompleted();

}
