import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'services.dart';
import 'sORaDetails.dart';

class EssentialServicesPage extends StatelessWidget {
  const EssentialServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 7,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Santé & Sécurité'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Tous'),
              Tab(text: 'Pharmacies'),
              Tab(text: 'Hôpitaux'),
              Tab(text: 'Cliniques'),
              Tab(text: 'Commissariats'),
              Tab(text: 'Gendarmerie'),
              Tab(text: 'Pompiers'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            EssentialServicesList(category: 'Tous'),
            EssentialServicesList(category: 'Pharmacies'),
            EssentialServicesList(category: 'Hôpitaux'),
            EssentialServicesList(category: 'Cliniques'),
            EssentialServicesList(category: 'Commissariats'),
            EssentialServicesList(category: 'Gendarmerie'),
            EssentialServicesList(category: 'Pompiers'),
          ],
        ),
      ),
    );
  }
}

class EssentialServicesList extends StatelessWidget {
  final String category;

  const EssentialServicesList({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final communeId =
        context.watch<CommuneState>().selectedCommune ?? CommuneId.douala2e;
    final allServices =
        kEssentialServicesByCommune[communeId] ?? const <ServiceEntry>[];

    final services = allServices.where((service) {
      if (category == 'Tous') {
        return true;
      }
      return service.category == category;
    }).toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    if (services.isEmpty) {
      return const Center(
        child: Text('Aucun service essentiel dans cette catégorie.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      itemCount: services.length,
      itemBuilder: (context, index) {
        return EssentialServiceCard(service: services[index]);
      },
    );
  }
}

class EssentialServiceCard extends StatelessWidget {
  final ServiceEntry service;

  const EssentialServiceCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final dutyColor = service.isOnDuty ? Colors.red : Colors.green;

    return Card.outlined(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailPage(item: service.toDetailItem(), isService: true),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(service.image),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            service.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          service.phone,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16, color: Colors.grey),
                        Expanded(
                          child: Text(
                            ' ${service.location}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              fontStyle: FontStyle.italic,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Chip(
                          label: Text(service.serviceSubtype),
                          visualDensity: VisualDensity.compact,
                        ),
                        Chip(
                          label: Text(service.isOnDuty ? 'DE GARDE' : 'OUVERT'),
                          backgroundColor: dutyColor.withValues(alpha: 0.16),
                          labelStyle: TextStyle(
                            color: dutyColor,
                            fontWeight: FontWeight.bold,
                          ),
                          visualDensity: VisualDensity.compact,
                        ),
                        if (service.openingHours.contains('24h'))
                          const Chip(
                            label: Text('24H'),
                            visualDensity: VisualDensity.compact,
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      service.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
