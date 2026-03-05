import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'alertes.dart';
import 'calendrier.dart';
import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'data/communes/commune_data_registry.dart';
import 'message_state.dart';
import 'messages.dart';
import 'notification_state.dart';
import 'projets.dart';
import 'services.dart';
import 'suivi.dart';
import 'sORaDetails.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationState = context.watch<NotificationState>();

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
    final notificationState = context.read<NotificationState>();

    return Card(
      color: notification.isRead ? null : Colors.blue.shade50,
      child: ListTile(
        leading: _buildNotificationIcon(),
        title: Text(
          notification.title,
          style: TextStyle(
            fontWeight:
                notification.isRead ? FontWeight.normal : FontWeight.bold,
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
        return const CircleAvatar(
          backgroundImage: AssetImage('assets/images/logo.png'),
        );
      case NotificationType.promotion:
        return CircleAvatar(
          backgroundImage: NetworkImage(
            notification.imageUrl ??
                'https://picsum.photos/seed/default/100/100',
          ),
        );
      case NotificationType.event:
        return const CircleAvatar(child: Icon(Icons.event));
      case NotificationType.message:
        return const CircleAvatar(child: Icon(Icons.message));
    }
  }

  void _navigateToSource(BuildContext context) {
    final communeId =
        context.read<CommuneState>().selectedCommune ?? CommuneId.douala2e;

    switch (notification.type) {
      case NotificationType.post:
        final projects =
            kProjectsByCommune[communeId] ?? const <MunicipalProject>[];
        final sourceId = notification.sourceId;
        final project = sourceId == null
            ? null
            : projects
                .where((candidate) => candidate.id == sourceId)
                .cast<MunicipalProject?>()
                .firstWhere((candidate) => candidate != null,
                    orElse: () => null);

        if (project != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProjectDetailPage(project: project),
            ),
          );
          return;
        }

        Navigator.pushReplacementNamed(context, '/');
        break;

      case NotificationType.alert:
        final alerts = kAlertsByCommune[communeId] ?? const <Alert>[];
        final sourceId = notification.sourceId;
        final alert = sourceId == null
            ? null
            : alerts
                .where((candidate) => candidate.id == sourceId)
                .cast<Alert?>()
                .firstWhere((candidate) => candidate != null,
                    orElse: () => null);

        if (alert != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AlertDetailPage(alert: alert)),
          );
          return;
        }

        Navigator.pushNamed(context, '/alertes');
        break;

      case NotificationType.promotion:
        final item = _findServiceById(communeId, notification.sourceId);
        if (item != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  DetailPage(item: item.toDetailItem(), isService: true),
            ),
          );
          return;
        }

        Navigator.pushNamed(context, '/market');
        break;

      case NotificationType.event:
        final events = kEventsByCommune[communeId] ?? const <Event>[];
        final sourceId = notification.sourceId;
        final event = sourceId == null
            ? null
            : events
                .where((candidate) => candidate.id == sourceId)
                .cast<Event?>()
                .firstWhere((candidate) => candidate != null,
                    orElse: () => null);

        if (event != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EventDetailPage(event: event)),
          );
          return;
        }

        Navigator.pushNamed(context, '/calendrier');
        break;

      case NotificationType.message:
        final sourceId = notification.sourceId;
        final messageState = context.read<MessageState>();
        final message = sourceId == null
            ? null
            : messageState.messages
                .where((candidate) => candidate.id == sourceId)
                .cast<PersonalMessage?>()
                .firstWhere((candidate) => candidate != null,
                    orElse: () => null);

        if (message != null) {
          messageState.markAsRead(message.id);
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => MessageDetailPage(message: message)),
          );
          return;
        }

        Navigator.pushReplacementNamed(context, '/messages', arguments: 4);
        break;

      case NotificationType.document:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DocumentTrackingPage(
              initialDocumentNumber: notification.sourceId,
            ),
          ),
        );
        break;
    }
  }

  ServiceEntry? _findServiceById(CommuneId communeId, String? sourceId) {
    if (sourceId == null) {
      return null;
    }

    final general =
        kGeneralServicesByCommune[communeId] ?? const <ServiceEntry>[];
    for (final service in general) {
      if (service.id == sourceId) {
        return service;
      }
    }

    final essential =
        kEssentialServicesByCommune[communeId] ?? const <ServiceEntry>[];
    for (final service in essential) {
      if (service.id == sourceId) {
        return service;
      }
    }

    return null;
  }
}
