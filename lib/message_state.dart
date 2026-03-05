import 'package:flutter/foundation.dart';
import 'messages.dart';
import 'data/communes/commune_data_registry.dart';
import 'commune/commune_model.dart';

class MessageState extends ChangeNotifier {
  CommuneId? _currentCommune;
  List<PersonalMessage> _messages = [];
  List<SentMessage> _sentMessages = [];
  final Map<CommuneId, List<SentMessage>> _sentMessagesByCommune = {
    CommuneId.douala2e: [],
    CommuneId.douala5e: [],
  };

  List<PersonalMessage> get messages => _messages;
  List<SentMessage> get sentMessages => _sentMessages;

  int get unreadCount => _messages.where((m) => !m.isRead).length;

  void loadMessagesForCommune(CommuneId? communeId) {
    if (communeId == _currentCommune) {
      return; // Déjà chargé
    }

    _currentCommune = communeId;
    final effectiveCommune = communeId ?? CommuneId.douala2e;
    _messages = List.from(kMessagesByCommune[effectiveCommune] ?? []);
    _sentMessages = List.from(
        _sentMessagesByCommune[effectiveCommune] ?? const <SentMessage>[]);
    notifyListeners();
  }

  void sendMessage(SentMessage message) {
    final effectiveCommune = _currentCommune ?? CommuneId.douala2e;
    _sentMessagesByCommune.putIfAbsent(effectiveCommune, () => <SentMessage>[]);
    _sentMessagesByCommune[effectiveCommune]!.insert(0, message);
    _sentMessages.insert(0, message); // Ajoute en tête (plus récent)
    notifyListeners();
  }

  int sentCountForCurrentCommune() {
    return _sentMessages.length;
  }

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
