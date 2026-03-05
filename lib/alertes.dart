import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'data/communes/commune_data_registry.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alertes'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // Implémentez ici la logique de filtrage des alertes
            },
          ),
        ],
      ),
      body: const AlertsList(),
    );
  }
}

class AlertsList extends StatefulWidget {
  const AlertsList({super.key});

  @override
  State<AlertsList> createState() => _AlertsListState();
}

class _AlertsListState extends State<AlertsList> {
  @override
  Widget build(BuildContext context) {
    final communeId =
        context.watch<CommuneState>().selectedCommune ?? CommuneId.douala2e;
    final alerts = kAlertsByCommune[communeId] ?? const <Alert>[];

    if (alerts.isEmpty) {
      return const Center(
        child: Text('Aucune alerte disponible pour le moment.'),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: alerts.length,
      separatorBuilder: (_, __) => const SizedBox(height: 2),
      itemBuilder: (context, index) {
        return AlertCard(alert: alerts[index]);
      },
    );
  }
}

class Alert {
  final String id;
  final String title;
  final String summary;
  final String description;
  final DateTime date;
  final AlertSeverity severity;

  Alert({
    required this.id,
    required this.title,
    required this.summary,
    required this.description,
    required this.date,
    required this.severity,
  });
}

enum AlertSeverity { low, medium, high }

class AlertCard extends StatelessWidget {
  final Alert alert;

  const AlertCard({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final severityColor = _severityColor(colorScheme);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AlertDetailPage(alert: alert),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildSeverityIcon(colorScheme),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: severityColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      _severityLabel(),
                      style: TextStyle(
                        color: severityColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    _formatDate(alert.date),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                alert.title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                alert.summary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Voir le détail et les recommandations',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSeverityIcon(ColorScheme colorScheme) {
    IconData iconData;
    Color color;
    switch (alert.severity) {
      case AlertSeverity.low:
        iconData = Icons.info_outline;
        color = colorScheme.primary;
        break;
      case AlertSeverity.medium:
        iconData = Icons.warning_amber_rounded;
        color = colorScheme.tertiary;
        break;
      case AlertSeverity.high:
        iconData = Icons.error_outline;
        color = colorScheme.error;
        break;
    }
    return Icon(iconData, color: color);
  }

  Color _severityColor(ColorScheme colorScheme) {
    switch (alert.severity) {
      case AlertSeverity.low:
        return colorScheme.primary;
      case AlertSeverity.medium:
        return colorScheme.tertiary;
      case AlertSeverity.high:
        return colorScheme.error;
    }
  }

  String _severityLabel() {
    switch (alert.severity) {
      case AlertSeverity.low:
        return 'Information';
      case AlertSeverity.medium:
        return 'Vigilance';
      case AlertSeverity.high:
        return 'Urgent';
    }
  }

  String _formatDate(DateTime date) {
    final difference = DateTime.now().difference(date);
    if (difference.inDays > 0) {
      return 'Il y a ${difference.inDays} jour${difference.inDays > 1 ? 's' : ''}';
    } else if (difference.inHours > 0) {
      return 'Il y a ${difference.inHours} heure${difference.inHours > 1 ? 's' : ''}';
    } else {
      return 'Il y a ${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''}';
    }
  }
}

class AlertDetailPage extends StatelessWidget {
  final Alert alert;

  const AlertDetailPage({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(alert.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildSeverityIcon(colorScheme),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color:
                        _severityColor(colorScheme).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _severityLabel(),
                    style: TextStyle(
                      color: _severityColor(colorScheme),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  _formatDate(alert.date),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              alert.summary,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(alert.description),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/messages');
              },
              icon: const Icon(Icons.mail_outline),
              label: const Text('Contacter la mairie'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeverityIcon(ColorScheme colorScheme) {
    IconData iconData;
    Color color;
    switch (alert.severity) {
      case AlertSeverity.low:
        iconData = Icons.info_outline;
        color = colorScheme.primary;
        break;
      case AlertSeverity.medium:
        iconData = Icons.warning_amber_rounded;
        color = colorScheme.tertiary;
        break;
      case AlertSeverity.high:
        iconData = Icons.error_outline;
        color = colorScheme.error;
        break;
    }
    return Icon(iconData, color: color);
  }

  Color _severityColor(ColorScheme colorScheme) {
    switch (alert.severity) {
      case AlertSeverity.low:
        return colorScheme.primary;
      case AlertSeverity.medium:
        return colorScheme.tertiary;
      case AlertSeverity.high:
        return colorScheme.error;
    }
  }

  String _severityLabel() {
    switch (alert.severity) {
      case AlertSeverity.low:
        return 'Information';
      case AlertSeverity.medium:
        return 'Vigilance';
      case AlertSeverity.high:
        return 'Urgent';
    }
  }

  String _formatDate(DateTime date) {
    // Même méthode que dans AlertCard
    final difference = DateTime.now().difference(date);
    if (difference.inDays > 0) {
      return 'Il y a ${difference.inDays} jour${difference.inDays > 1 ? 's' : ''}';
    } else if (difference.inHours > 0) {
      return 'Il y a ${difference.inHours} heure${difference.inHours > 1 ? 's' : ''}';
    } else {
      return 'Il y a ${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''}';
    }
  }
}
