import 'package:flutter/foundation.dart';
import 'data/communes/commune_data_registry.dart';
import 'commune/commune_model.dart';

class NotificationState extends ChangeNotifier {
  CommuneId? _currentCommune;
  List<NotiNotification> _notifications = [];

  List<NotiNotification> get notifications => _notifications;

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  void loadNotificationsForCommune(CommuneId? communeId) {
    if (communeId == _currentCommune) {
      return; // Déjà chargé
    }

    _currentCommune = communeId;
    _notifications = communeId == null
        ? []
        : List.from(kNotificationsByCommune[communeId] ?? []);
    notifyListeners();
  }

  void markAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notifications[index].isRead = true;
      notifyListeners();
    }
  }

  void markAllAsRead() {
    for (var notification in _notifications) {
      notification.isRead = true;
    }
    notifyListeners();
  }
}

enum NotificationType { post, alert, promotion, event, message, document }

class NotiNotification {
  final String id;
  final String title;
  final String content;
  final String time;
  bool isRead;
  final NotificationType type;
  final String? imageUrl;
  final String? sourceId;

  NotiNotification({
    required this.id,
    required this.title,
    required this.content,
    required this.time,
    required this.isRead,
    required this.type,
    this.imageUrl,
    this.sourceId,
  });
}
