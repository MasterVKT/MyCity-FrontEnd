import 'package:flutter/foundation.dart';
import 'messages.dart';

class MessageState extends ChangeNotifier {
  List<PersonalMessage> _messages = [
   PersonalMessage(
      id: '1',
      title: 'Relance dossier n°2024-001',
      content: 'Cher citoyen, nous vous rappelons que votre dossier n°2024-001 est en attente de pièces complémentaires. Merci de les fournir dans les plus brefs délais.',
      sender: 'Service Urbanisme',
      senderPosition: 'Chef de service',
      date: DateTime.now().subtract(const Duration(days: 2)),
      isRead: false,
    ),
    PersonalMessage(
      id: '2',
      title: 'Remerciements pour votre signalement',
      content: 'Nous tenons à vous remercier pour votre récent signalement concernant la fuite d\'eau rue de la Paix. Grâce à votre vigilance, nous avons pu intervenir rapidement et éviter des dégâts plus importants.',
      sender: 'Service Technique',
      senderPosition: 'Responsable maintenance',
      date: DateTime.now().subtract(const Duration(days: 5)),
      isRead: true,
    ),
    PersonalMessage(
      id: '3',
      title: 'Joyeux anniversaire !',
      content: 'Cher citoyen de Douala 2e, en ce jour spécial, je vous souhaite un joyeux anniversaire. Que cette journée soit remplie de joie et de bonheur. Votre présence dans notre communauté est précieuse.',
      sender: 'Cabinet du Maire',
      senderPosition: 'Maire',
      date: DateTime.now().subtract(const Duration(days: 1)),
      isRead: false,
    ),
  ];

  List<PersonalMessage> get messages => _messages;

  int get unreadCount => _messages.where((m) => !m.isRead).length;

  void markAllAsRead() {
    for (var message in _messages) {
      message.isRead = true;
    }
    notifyListeners();
  }

  void markAsRead(String messageId) {
    final message = _messages.firstWhere((m) => m.id == messageId);
    message.isRead = true;
    notifyListeners();
  }
}