import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'message_state.dart';

class PersonalMessagesPage extends StatefulWidget {
  const PersonalMessagesPage({Key? key}) : super(key: key);

  @override
  _PersonalMessagesPageState createState() => _PersonalMessagesPageState();
}

class _PersonalMessagesPageState extends State<PersonalMessagesPage> {
  

  @override
  Widget build(BuildContext context) {
    final messageState = Provider.of<MessageState>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages personnels'),
        actions: [
          IconButton(
            icon: const Icon(Icons.mark_email_read),
            onPressed: () {
              messageState.markAllAsRead();
            },
            tooltip: 'Marquer tout comme lu',
          ),
        ],
      ),
      body: messageState.messages.isEmpty
          ? const Center(child: Text('Aucun message'))
          : ListView.builder(
              itemCount: messageState.messages.length,
              itemBuilder: (context, index) {
                return MessageTile(
                  message: messageState.messages[index],
                  onTap: () => _showMessageDetails(context, messageState.messages[index]),
                );
              },
            ),
    );
  }


  // void _markAllAsRead() {
  //   setState(() {
  //     for (var message in messages) {
  //       message.isRead = true;
  //     }
  //   });
  // }

  void _showMessageDetails(BuildContext context, PersonalMessage message) {
    Provider.of<MessageState>(context, listen: false).markAsRead(message.id);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MessageDetailPage(message: message),
      ),
    );
  }
}

class MessageTile extends StatelessWidget {
  final PersonalMessage message;
  final VoidCallback onTap;

  const MessageTile({Key? key, required this.message, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: message.isRead ? Colors.grey : Colors.blue,
        child: Icon(
          Icons.message,
          color: Colors.white,
        ),
      ),
      title: Text(
        message.title,
        style: TextStyle(
          fontWeight: message.isRead ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      subtitle: Text(
        '${message.sender} - ${DateFormat('dd/MM/yyyy').format(message.date)}',
        style: TextStyle(
          fontStyle: FontStyle.italic,
          color: message.isRead ? Colors.grey : Colors.black54,
        ),
      ),
      trailing: message.isRead ? null : const Icon(Icons.fiber_new, color: Colors.red),
      onTap: onTap,
    );
  }
}

class MessageDetailPage extends StatelessWidget {
  final PersonalMessage message;

  const MessageDetailPage({Key? key, required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails du message'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'De: ${message.sender} (${message.senderPosition})',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
            Text(
              'Date: ${DateFormat('dd/MM/yyyy HH:mm').format(message.date)}',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(
              message.content,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class PersonalMessage {
  final String id;
  final String title;
  final String content;
  final String sender;
  final String senderPosition;
  final DateTime date;
  bool isRead;

  PersonalMessage({
    required this.id,
    required this.title,
    required this.content,
    required this.sender,
    required this.senderPosition,
    required this.date,
    this.isRead = false,
  });
}