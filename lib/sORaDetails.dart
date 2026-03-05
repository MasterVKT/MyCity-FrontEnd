import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'data/communes/commune_data_registry.dart';
import 'messages.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> item;
  final bool isService; // true if it's a service, false if it's an association

  const DetailPage({super.key, required this.item, required this.isService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                item['name']!,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(1.0, 1.0),
                      blurRadius: 3.0,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                  ],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    item['image']!,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isService ? Icons.business : Icons.group,
                          color: Colors.blue,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isService ? 'Service' : 'Association',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      item['description']!,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.grey),
                        const SizedBox(width: 8),
                        Text(
                          item['location']!,
                          style:
                              const TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.phone, color: Colors.grey),
                        const SizedBox(width: 8),
                        Text(
                          item['phone']!,
                          style:
                              const TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                    if (isService) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.schedule, color: Colors.grey),
                          const SizedBox(width: 8),
                          Text(
                            (item['openingHours'] as String?) ??
                                'Horaires non renseignés',
                            style: const TextStyle(
                                fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          if ((item['serviceSubtype'] as String?) != null)
                            Chip(label: Text(item['serviceSubtype'] as String)),
                          if ((item['isOnDuty'] as bool?) == true)
                            const Chip(label: Text('DE GARDE')),
                          if (((item['openingHours'] as String?) ?? '')
                              .contains('24h'))
                            const Chip(label: Text('24H')),
                          if ((item['quartier'] as String?) != null)
                            Chip(label: Text('Quartier: ${item['quartier']}')),
                        ],
                      ),
                      if ((item['emergencyPhone'] as String?) != null) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.emergency,
                                color: Colors.redAccent),
                            const SizedBox(width: 8),
                            Text(
                              'Urgence: ${item['emergencyPhone']}',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.redAccent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                    const SizedBox(height: 24),
                    const Text(
                      'Galerie Photos',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5, // Remplacez par le nombre réel de photos
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.network(
                                'https://picsum.photos/200/200?random=$index',
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.message),
                      label: const Text('Envoyer un message'),
                      onPressed: () {
                        final communeId =
                            context.read<CommuneState>().selectedCommune ??
                                CommuneId.douala2e;
                        final recipients = kRecipientsByCommune[communeId] ??
                            const <Recipient>[];
                        final recipientId = item['recipientId'] as String?;
                        Recipient? preselected;

                        if (recipientId != null) {
                          for (final recipient in recipients) {
                            if (recipient.id == recipientId) {
                              preselected = recipient;
                              break;
                            }
                          }
                        }

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ComposeMessagePage(
                              preselectedRecipient: preselected,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (isService)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.star),
                        label: const Text('Voir les démarches liées'),
                        onPressed: () {
                          Navigator.pushNamed(context, '/demarches');
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                      ),
                    if (!isService)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.volunteer_activism),
                        label: const Text('Devenir bénévole'),
                        onPressed: () {
                          // Implémenter la logique pour devenir bénévole
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                      ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
