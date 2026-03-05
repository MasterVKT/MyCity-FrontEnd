import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'data/communes/commune_data_registry.dart';
import 'messages.dart';

class Official {
  final String id;
  final String name;
  final String role;
  final String bio;
  final String quartier;
  final String imageUrl;
  final String recipientId;

  const Official({
    required this.id,
    required this.name,
    required this.role,
    required this.bio,
    required this.quartier,
    required this.imageUrl,
    required this.recipientId,
  });
}

final Map<CommuneId, List<Official>> kOfficialsByCommune = {
  CommuneId.douala2e: const [
    Official(
      id: 'off_d2_1',
      name: 'Cabinet du Maire',
      role: 'Exécutif municipal',
      bio: 'Coordonne les actions prioritaires de la mairie.',
      quartier: 'Hôtel de Ville',
      imageUrl: 'https://picsum.photos/id/1005/300/300',
      recipientId: 'cm_d2',
    ),
    Official(
      id: 'off_d2_2',
      name: 'Chef de Quartier New Bell',
      role: 'Autorité de quartier',
      bio: 'Interface de proximité avec les habitants de New Bell.',
      quartier: 'New Bell',
      imageUrl: 'https://picsum.photos/id/1011/300/300',
      recipientId: 'q_newbell_d2',
    ),
    Official(
      id: 'off_d2_3',
      name: 'Service Technique Municipal',
      role: 'Direction technique',
      bio: 'Pilote les interventions de voirie et d’assainissement.',
      quartier: 'Akwa',
      imageUrl: 'https://picsum.photos/id/1027/300/300',
      recipientId: 'st_d2',
    ),
  ],
  CommuneId.douala5e: const [
    Official(
      id: 'off_d5_1',
      name: 'Cabinet du Maire',
      role: 'Exécutif municipal',
      bio: 'Coordination des projets structurants de Douala 5e.',
      quartier: 'Logbessou',
      imageUrl: 'https://picsum.photos/id/1012/300/300',
      recipientId: 'cm_d5',
    ),
    Official(
      id: 'off_d5_2',
      name: 'Chef de Quartier Logbessou',
      role: 'Autorité de quartier',
      bio: 'Relais terrain pour les demandes de proximité.',
      quartier: 'Logbessou',
      imageUrl: 'https://picsum.photos/id/1001/300/300',
      recipientId: 'q_logbessou_d5',
    ),
    Official(
      id: 'off_d5_3',
      name: 'Commission des Travaux',
      role: 'Conseil municipal',
      bio: 'Suit l’exécution des projets de voirie et d’équipements.',
      quartier: 'PK10',
      imageUrl: 'https://picsum.photos/id/1019/300/300',
      recipientId: 'cm_travaux_d5',
    ),
  ],
};

class OfficialsDirectoryPage extends StatelessWidget {
  const OfficialsDirectoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final communeId =
        context.watch<CommuneState>().selectedCommune ?? CommuneId.douala2e;
    final officials = kOfficialsByCommune[communeId] ?? const <Official>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nos Responsables'),
      ),
      body: ListView.builder(
        itemCount: officials.length,
        itemBuilder: (context, index) {
          final official = officials[index];
          return Card.outlined(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(official.imageUrl),
              ),
              title: Text(official.name),
              subtitle: Text('${official.role} • ${official.quartier}'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        OfficialDetailPage(official: official),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class OfficialDetailPage extends StatelessWidget {
  final Official official;

  const OfficialDetailPage({super.key, required this.official});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(official.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(official.imageUrl),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        official.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('${official.role} • ${official.quartier}'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(official.bio, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                final communeId =
                    context.read<CommuneState>().selectedCommune ??
                        CommuneId.douala2e;
                final recipients =
                    kRecipientsByCommune[communeId] ?? const <Recipient>[];
                Recipient? preselected;
                for (final recipient in recipients) {
                  if (recipient.id == official.recipientId) {
                    preselected = recipient;
                    break;
                  }
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ComposeMessagePage(preselectedRecipient: preselected),
                  ),
                );
              },
              icon: const Icon(Icons.forward_to_inbox_outlined),
              label: const Text('Lui écrire'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
