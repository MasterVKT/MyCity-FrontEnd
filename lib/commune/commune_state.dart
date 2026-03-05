import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'commune_model.dart';

class CommuneState extends ChangeNotifier {
  static const String _storageKey = 'selected_commune';

  CommuneId? _selectedCommune;
  bool _isInitialized = false;

  CommuneId? get selectedCommune => _selectedCommune;
  bool get isInitialized => _isInitialized;
  bool get hasSelection => _selectedCommune != null;

  Future<void> initialize() async {
    if (_isInitialized) {
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final storedValue = prefs.getString(_storageKey);
    _selectedCommune = communeIdFromKey(storedValue);
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> setCommune(CommuneId communeId) async {
    _selectedCommune = communeId;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, getCommuneInfo(communeId).key);
    notifyListeners();
  }
}
