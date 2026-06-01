import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JsonBackendStore {
  JsonBackendStore._();

  static final JsonBackendStore instance = JsonBackendStore._();
  static const _storageKey = 'smart_village_backend_json';
  static const _seedAsset =
      'packages/smart_village_backend/data/smart_village_seed.json';

  Map<String, dynamic>? _cache;

  Future<Map<String, dynamic>> read() async {
    if (_cache != null) return _cache!;

    final prefs = await SharedPreferences.getInstance();
    final storedJson = prefs.getString(_storageKey);
    if (storedJson != null) {
      _cache = jsonDecode(storedJson) as Map<String, dynamic>;
      return _cache!;
    }

    final seedJson = await rootBundle.loadString(_seedAsset);
    _cache = jsonDecode(seedJson) as Map<String, dynamic>;
    await write(_cache!);
    return _cache!;
  }

  Future<void> write(Map<String, dynamic> data) async {
    _cache = data;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(data));
  }

  Future<void> reset() async {
    _cache = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}
