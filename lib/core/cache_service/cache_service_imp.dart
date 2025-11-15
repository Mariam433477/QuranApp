part of 'cache_service.dart';

/// Implementation of CacheRepository using Shared Preferences.
/// This class behaves as a lazy singleton to ensure a single cache instance.
class CacheServiceImp implements CacheService {
  static final CacheServiceImp _instance = CacheServiceImp._internal();

  SharedPreferences? _prefs;

  CacheServiceImp._internal();

  factory CacheServiceImp() => _instance;

  /// Initializes the underlying storage. Must be invoked once at app start.
  Future<void> init({SharedPreferences? prefs}) async {
    _prefs ??= prefs ?? await SharedPreferences.getInstance();
  }

  SharedPreferences get _prefsOrThrow {
    final prefs = _prefs;
    if (prefs == null) {
      throw StateError(
        'CacheServiceImp is not initialized. Call init() before using it.',
      );
    }
    return prefs;
  }

  @override
  Future<void> put(String key, String value) async {
    final prefs = _prefsOrThrow;
    await prefs.setString(key, value);
  }

  @override
  String? get(String key) {
    final prefs = _prefsOrThrow;
    return prefs.getString(key);
  }

  @override
  Future<bool> containsKey(String key) async {
    final prefs = _prefsOrThrow;
    return prefs.containsKey(key);
  }

  @override
  Future<void> remove(String key) async {
    final prefs = _prefsOrThrow;
    await prefs.remove(key);
  }

  @override
  Future<void> clear() async {
    final prefs = _prefsOrThrow;
    await prefs.clear();
  }

  @override
  Future<List<String>> getAllKeys() async {
    final prefs = _prefsOrThrow;
    return prefs.getKeys().toList();
  }

  @override
  Future<Map<String, String>> getAll() async {
    final prefs = _prefsOrThrow;
    final result = <String, String>{};
    for (final key in prefs.getKeys()) {
      final value = prefs.getString(key);
      if (value != null) {
        result[key] = value;
      }
    }
    return result;
  }

  @override
  Future<void> putAll(Map<String, String> data) async {
    final prefs = _prefsOrThrow;
    for (final entry in data.entries) {
      await prefs.setString(entry.key, entry.value);
    }
  }

  @override
  Future<void> removeAll(List<String> keys) async {
    final prefs = _prefsOrThrow;
    for (final key in keys) {
      await prefs.remove(key);
    }
  }

  @override
  Future<void> setThemeIsDark(bool isDark) async {
    final prefs = _prefsOrThrow;
    await prefs.setBool(CacheKeys.isDarkTheme.key, isDark);
  }

  @override
  bool? isDarkTheme() {
    final prefs = _prefsOrThrow;
    return prefs.getBool(CacheKeys.isDarkTheme.key);
  }

  @override
  Future<void> saveFavoriteAzkarIds(List<String> ids) async {
    final prefs = _prefsOrThrow;
    await prefs.setStringList(CacheKeys.favoriteAzkarIds.key, ids);
  }

  @override
  List<String> getFavoriteAzkarIds() {
    final prefs = _prefsOrThrow;
    return List.unmodifiable(
      prefs.getStringList(CacheKeys.favoriteAzkarIds.key) ?? <String>[],
    );
  }

  @override
  Future<void> addFavoriteAzkarId(String id) async {
    final current = getFavoriteAzkarIds().toList();
    if (current.contains(id)) return;
    current.add(id);
    await saveFavoriteAzkarIds(current);
  }

  @override
  Future<void> removeFavoriteAzkarId(String id) async {
    final current = getFavoriteAzkarIds().toList();
    if (!current.remove(id)) return;
    await saveFavoriteAzkarIds(current);
  }

  @override
  bool isFavoriteAzkarId(String id) {
    return getFavoriteAzkarIds().contains(id);
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    final prefs = _prefsOrThrow;
    await prefs.setBool(CacheKeys.onboardingCompleted.key, completed);
  }

  @override
  bool isOnboardingCompleted() {
    final prefs = _prefsOrThrow;
    return prefs.getBool(CacheKeys.onboardingCompleted.key) ?? false;
  }
}
