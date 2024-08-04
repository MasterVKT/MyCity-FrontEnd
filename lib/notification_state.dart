import 'package:flutter/foundation.dart';

class NotificationState extends ChangeNotifier {
  List<NotiNotification> _notifications = [
    NotiNotification(
      id: '1',
      title: "Nouveau post de la commune",
      content: "La mairie de Douala 2e a publié un nouveau post sur les travaux de rénovation du marché central.",
      time: "Il y a 30 minutes",
      isRead: false,
      type: NotificationType.post,
    ),
    NotiNotification(
      id: '2',
      title: "Alerte inondation",
      content: "Risque d'inondation dans le quartier Nylon. Prenez les précautions nécessaires.",
      time: "Il y a 3 heures",
      isRead: false,
      type: NotificationType.alert,
    ),
    NotiNotification(
      id: '3',
      title: "Nouveau message",
      content: "Vous avez reçu un nouveau message du Service Urbanisme.",
      time: "Il y a 2 heures",
      isRead: false,
      type: NotificationType.message,
    ),
    NotiNotification(
      id: '4',
      title: "Traitement de dossier terminé",
      content: "Votre dossier n°2023-045 a été traité. Veuillez vous présenter à la mairie.",
      time: "Il y a 1 heure",
      isRead: false,
      type: NotificationType.document,
    ),
  ];

  List<NotiNotification> get notifications => _notifications;

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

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