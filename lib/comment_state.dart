import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CommentState extends ChangeNotifier {
  static const String _storageKey = 'mycity_user_comments_v1';

  final Map<String, List<String>> _userCommentsByObjectId = {};
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  CommentState() {
    _loadFromStorage();
  }

  Future<void> _loadFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);

      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          for (final entry in decoded.entries) {
            final key = entry.key;
            final value = entry.value;
            if (value is List) {
              _userCommentsByObjectId[key] =
                  value.map((item) => item.toString()).toList();
            }
          }
        }
      }
    } catch (error) {
      debugPrint('CommentState load error: $error');
    } finally {
      _isInitialized = true;
      notifyListeners();
    }
  }

  List<String> getComments(
    String objectId, {
    List<String> seedComments = const <String>[],
  }) {
    final userComments = _userCommentsByObjectId[objectId] ?? const <String>[];
    return <String>[...userComments, ...seedComments];
  }

  Future<void> addComment(String objectId, String comment) async {
    final value = comment.trim();
    if (value.isEmpty) {
      return;
    }

    _userCommentsByObjectId.putIfAbsent(objectId, () => <String>[]).insert(0, value);
    notifyListeners();
    await _saveToStorage();
  }

  Future<void> _saveToStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_storageKey, jsonEncode(_userCommentsByObjectId));
    } catch (error) {
      debugPrint('CommentState save error: $error');
    }
  }
}
