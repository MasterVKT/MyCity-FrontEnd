import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'main.dart';
import 'messages.dart';
import 'notification_state.dart';
import 'dart:async';
import 'sORaDetails.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationState = Provider.of<NotificationState>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),

        actions: [
          IconButton(
            icon: const Icon(Icons.mark_email_read),
            onPressed: () {
              notificationState.markAllAsRead();
            },
            tooltip: 'Marquer tout comme lu',
          ),
        ],
      ),
      body: notificationState.notifications.isEmpty
          ? const Center(child: Text('Aucune notification'))
          : ListView.builder(
              itemCount: notificationState.notifications.length,
              itemBuilder: (context, index) {
                return NotificationCard(
                  notification: notificationState.notifications[index],
                );
              },
            ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final NotiNotification notification;

  const NotificationCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final notificationState = Provider.of<NotificationState>(context, listen: false);

    return Card(
      color: notification.isRead ? null : Colors.blue.shade50,
      surfaceTintColor: notification.isRead?  const Color.fromARGB(179, 217, 217, 217):null,
      child: ListTile(
        leading: _buildNotificationIcon(),
        title: Text(
          notification.title,
          style: TextStyle(
            fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(notification.content),
            const SizedBox(height: 4),
            Text(
              notification.time,
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ],
        ),
        onTap: () {
          notificationState.markAsRead(notification.id);
          _navigateToSource(context);
        },
      ),
    );
  }

  Widget _buildNotificationIcon() {
    switch (notification.type) {
      case NotificationType.post:
      case NotificationType.alert:
      case NotificationType.document:
        return CircleAvatar(
          backgroundImage: const AssetImage('assets/images/logo.png'),
        );
      case NotificationType.promotion:
        return CircleAvatar(
          backgroundImage: NetworkImage(notification.imageUrl!),
        );
      case NotificationType.event:
        return const CircleAvatar(child: Icon(Icons.event));
      case NotificationType.message:
        return const CircleAvatar(child: Icon(Icons.message));
    }
  }

  void _navigateToSource(BuildContext context) {
    switch (notification.type) {
      case NotificationType.post:
        Navigator.pushReplacementNamed(context, '/');
        break;
      case NotificationType.alert:
        Navigator.pushNamed(context, '/alertes');
        break;
      case NotificationType.promotion:
        if (notification.sourceId != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(
                item: getItemDetails(notification.sourceId!),
                isService: isService(notification.sourceId!),
              ),
            ),
          );
        }
        break;
      case NotificationType.event:
        Navigator.pushNamed(context, '/calendrier');
        break;
      case NotificationType.message:
        Navigator.pushReplacementNamed(context, '/messages', arguments: 4);
        break;
      case NotificationType.document:
        Navigator.pushNamed(context, '/suivi');
        break;
    }
  }
}

// Ces fonctions doivent être implémentées ailleurs dans votre code
Map<String, dynamic> getItemDetails(String id) {
  // Implémentez la logique pour récupérer les détails du service ou de l'association
  return {};
}

bool isService(String id) {
  // Implémentez la logique pour déterminer si l'ID correspond à un service ou une association
  return true;
}