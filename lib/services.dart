import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'sORaDetails.dart';

class ServiceEntry {
  final String id;
  final String name;
  final String description;
  final String phone;
  final String location;
  final String image;
  final bool isPremium;
  final String category;
  final String serviceSubtype;
  final String openingHours;
  final bool isOnDuty;
  final String emergencyPhone;
  final String recipientId;
  final bool isPrivate;

  const ServiceEntry({
    required this.id,
    required this.name,
    required this.description,
    required this.phone,
    required this.location,
    required this.image,
    required this.isPremium,
    required this.category,
    required this.serviceSubtype,
    required this.openingHours,
    required this.isOnDuty,
    required this.emergencyPhone,
    required this.recipientId,
    this.isPrivate = false,
  });

  Map<String, dynamic> toDetailItem() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'phone': phone,
      'location': location,
      'image': image,
      'isPremium': isPremium,
      'category': category,
      'serviceSubtype': serviceSubtype,
      'openingHours': openingHours,
      'isOnDuty': isOnDuty,
      'emergencyPhone': emergencyPhone,
      'recipientId': recipientId,
      'isPrivate': isPrivate,
    };
  }
}

class ServicePage extends StatelessWidget {
  const ServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 7,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Services locaux'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Tous'),
              Tab(text: 'Administration'),
              Tab(text: 'Éducation'),
              Tab(text: 'Social'),
              Tab(text: 'Culture & Sport'),
              Tab(text: 'Transport'),
              Tab(text: 'Privé'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ServicesList(category: 'Tous'),
            ServicesList(category: 'Administration'),
            ServicesList(category: 'Éducation'),
            ServicesList(category: 'Social'),
            ServicesList(category: 'Culture & Sport'),
            ServicesList(category: 'Transport'),
            ServicesList(category: 'Privé'),
          ],
        ),
      ),
    );
  }
}

class ServicesList extends StatelessWidget {
  final String category;

  const ServicesList({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final communeId =
        context.watch<CommuneState>().selectedCommune ?? CommuneId.douala2e;
    final allServices =
        kGeneralServicesByCommune[communeId] ?? const <ServiceEntry>[];

    final services = allServices.where((service) {
      if (category == 'Tous') {
        return true;
      }
      if (category == 'Privé') {
        return service.isPrivate;
      }
      return service.category == category;
    }).toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    final premiumServices =
        services.where((service) => service.isPremium).toList();

    if (services.isEmpty) {
      return const Center(
        child: Text('Aucun service disponible pour cette catégorie.'),
      );
    }

    return ListView(
      children: [
        if (premiumServices.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Services Premium',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ...premiumServices
                    .map((service) => ServiceCard(service: service)),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tous les services',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...services.map((service) => ServiceCard(service: service)),
            ],
          ),
        ),
      ],
    );
  }
}

class ServiceCard extends StatelessWidget {
  final ServiceEntry service;

  const ServiceCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(
              item: service.toDetailItem(),
              isService: true,
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(service.image),
              radius: 25,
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
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        service.phone,
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.location_on,
                          size: 16, color: Colors.grey),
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
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      Chip(
                        label: Text(service.serviceSubtype),
                        visualDensity: VisualDensity.compact,
                      ),
                      if (service.openingHours.contains('24h'))
                        const Chip(
                          label: Text('24H'),
                          visualDensity: VisualDensity.compact,
                        ),
                      if (service.isPrivate)
                        Chip(
                          label: const Text('Privé'),
                          visualDensity: VisualDensity.compact,
                          backgroundColor:
                              Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    service.description,
                    style: const TextStyle(fontSize: 14),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final Map<CommuneId, List<ServiceEntry>> kGeneralServicesByCommune = {
  CommuneId.douala2e: const [
    ServiceEntry(
      id: 'srv_d2_admin_1',
      name: 'Guichet État Civil New Bell',
      description:
          'Traitement des actes de naissance, mariage et légalisation de documents.',
      phone: '233 43 11 20',
      location: 'Douala 2e, New Bell',
      image: 'https://picsum.photos/id/1025/200/200',
      isPremium: true,
      category: 'Administration',
      serviceSubtype: 'État civil',
      openingHours: '08h00 - 16h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'ec_d2',
    ),
    ServiceEntry(
      id: 'srv_d2_admin_2',
      name: 'Bureau Urbanisme Bali',
      description:
          'Information et dépôt des dossiers de permis de construire et lotissement.',
      phone: '233 43 55 41',
      location: 'Douala 2e, Bali',
      image: 'https://picsum.photos/id/1048/200/200',
      isPremium: false,
      category: 'Administration',
      serviceSubtype: 'Urbanisme',
      openingHours: '08h00 - 15h30',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'ur_d2',
    ),
    ServiceEntry(
      id: 'srv_d2_edu_1',
      name: 'Bibliothèque Municipale Akwa',
      description:
          'Espace lecture, appui scolaire et accès documentaire pour élèves et étudiants.',
      phone: '699 40 20 10',
      location: 'Douala 2e, Akwa',
      image: 'https://picsum.photos/id/1070/200/200',
      isPremium: false,
      category: 'Éducation',
      serviceSubtype: 'Bibliothèque',
      openingHours: '09h00 - 18h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'as_d5',
    ),
    ServiceEntry(
      id: 'srv_d2_edu_2',
      name: 'Centre Numérique Citoyen',
      description:
          'Accompagnement aux démarches en ligne et formation aux outils numériques.',
      phone: '690 20 88 14',
      location: 'Douala 2e, Deido',
      image: 'https://picsum.photos/id/180/200/200',
      isPremium: true,
      category: 'Éducation',
      serviceSubtype: 'Formation numérique',
      openingHours: '08h30 - 17h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_d2',
    ),
    ServiceEntry(
      id: 'srv_d2_soc_1',
      name: 'Centre Social Communal',
      description:
          'Orientation sociale, accompagnement familles vulnérables et appui administratif.',
      phone: '677 44 82 33',
      location: 'Douala 2e, New Bell',
      image: 'https://picsum.photos/id/64/200/200',
      isPremium: true,
      category: 'Social',
      serviceSubtype: 'Action sociale',
      openingHours: '08h00 - 16h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_d2',
    ),
    ServiceEntry(
      id: 'srv_d2_soc_2',
      name: 'Guichet Jeunesse & Emploi',
      description:
          'Information sur les formations, stages et programmes d’insertion locale.',
      phone: '695 61 27 09',
      location: 'Douala 2e, Akwa',
      image: 'https://picsum.photos/id/823/200/200',
      isPremium: false,
      category: 'Social',
      serviceSubtype: 'Insertion',
      openingHours: '08h30 - 16h30',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_conseil_d2',
    ),
    ServiceEntry(
      id: 'srv_d2_cul_1',
      name: 'Maison de la Culture',
      description:
          'Programmation artistique, ateliers culturels et activités communautaires.',
      phone: '233 45 90 10',
      location: 'Douala 2e, Bonanjo',
      image: 'https://picsum.photos/id/433/200/200',
      isPremium: false,
      category: 'Culture & Sport',
      serviceSubtype: 'Culture',
      openingHours: '10h00 - 19h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_d2',
    ),
    ServiceEntry(
      id: 'srv_d2_tr_1',
      name: 'Point Mobilité Urbaine',
      description:
          'Information trafic, itinéraires bus et coordination des points d’embarquement.',
      phone: '697 20 30 40',
      location: 'Douala 2e, Ndokoti',
      image: 'https://picsum.photos/id/1059/200/200',
      isPremium: false,
      category: 'Transport',
      serviceSubtype: 'Mobilité',
      openingHours: '06h00 - 20h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'st_d2',
    ),
    ServiceEntry(
      id: 'srv_d2_priv_1',
      name: 'Clinilog Express',
      description:
          'Entreprise privée de logistique urbaine et livraison de proximité pour commerces locaux.',
      phone: '677 10 20 30',
      location: 'Douala 2e, Akwa',
      image: 'https://picsum.photos/id/1080/200/200',
      isPremium: true,
      category: 'Transport',
      serviceSubtype: 'Logistique privée',
      openingHours: '08h00 - 20h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'st_d2',
      isPrivate: true,
    ),
    ServiceEntry(
      id: 'srv_d2_priv_2',
      name: 'Cabinet Juris Conseils',
      description:
          'Cabinet privé d’assistance administrative et juridique pour particuliers et PME.',
      phone: '655 31 45 60',
      location: 'Douala 2e, Bonanjo',
      image: 'https://picsum.photos/id/839/200/200',
      isPremium: false,
      category: 'Administration',
      serviceSubtype: 'Conseil privé',
      openingHours: '08h30 - 18h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_conseil_d2',
      isPrivate: true,
    ),
    ServiceEntry(
      id: 'srv_d2_priv_3',
      name: 'Studio Sport & Fitness Bali',
      description:
          'Centre privé de remise en forme avec encadrement sportif et activités bien-être.',
      phone: '699 14 82 11',
      location: 'Douala 2e, Bali',
      image: 'https://picsum.photos/id/119/200/200',
      isPremium: false,
      category: 'Culture & Sport',
      serviceSubtype: 'Fitness privé',
      openingHours: '06h00 - 22h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_conseil_d2',
      isPrivate: true,
    ),
    ServiceEntry(
      id: 'srv_d2_priv_4',
      name: 'Douala Connect Telecom',
      description:
          'Agence privée de services numériques et télécom pour particuliers et professionnels.',
      phone: '690 45 70 22',
      location: 'Douala 2e, Deido',
      image: 'https://picsum.photos/id/160/200/200',
      isPremium: true,
      category: 'Social',
      serviceSubtype: 'Télécom privé',
      openingHours: '08h00 - 19h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_d2',
      isPrivate: true,
    ),
  ],
  CommuneId.douala5e: const [
    ServiceEntry(
      id: 'srv_d5_admin_1',
      name: 'Guichet État Civil Logbessou',
      description:
          'Dépôt et retrait des actes administratifs, légalisation et informations citoyennes.',
      phone: '233 45 12 80',
      location: 'Douala 5e, Logbessou',
      image: 'https://picsum.photos/id/1031/200/200',
      isPremium: true,
      category: 'Administration',
      serviceSubtype: 'État civil',
      openingHours: '08h00 - 16h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'ec_d5',
    ),
    ServiceEntry(
      id: 'srv_d5_admin_2',
      name: 'Bureau Urbanisme PK10',
      description:
          'Accompagnement pour autorisations de bâtir et conformité urbaine.',
      phone: '677 20 40 90',
      location: 'Douala 5e, PK10',
      image: 'https://picsum.photos/id/1062/200/200',
      isPremium: false,
      category: 'Administration',
      serviceSubtype: 'Urbanisme',
      openingHours: '08h00 - 15h30',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'ur_d5',
    ),
    ServiceEntry(
      id: 'srv_d5_edu_1',
      name: 'Médiathèque de Logbessou',
      description:
          'Accès internet citoyen, ressources pédagogiques et appui aux devoirs.',
      phone: '690 18 22 55',
      location: 'Douala 5e, Logbessou',
      image: 'https://picsum.photos/id/111/200/200',
      isPremium: false,
      category: 'Éducation',
      serviceSubtype: 'Médiathèque',
      openingHours: '09h00 - 18h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'as_d5',
    ),
    ServiceEntry(
      id: 'srv_d5_edu_2',
      name: 'FabLab Communal',
      description:
          'Initiation numérique, impression 3D et prototypage pour jeunes entrepreneurs.',
      phone: '699 50 11 08',
      location: 'Douala 5e, PK12',
      image: 'https://picsum.photos/id/1/200/200',
      isPremium: true,
      category: 'Éducation',
      serviceSubtype: 'Innovation',
      openingHours: '09h00 - 17h30',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_d5',
    ),
    ServiceEntry(
      id: 'srv_d5_soc_1',
      name: 'Centre d’Action Sociale PK8',
      description:
          'Appui social, orientation des familles et soutien aux personnes vulnérables.',
      phone: '699 22 13 17',
      location: 'Douala 5e, PK8',
      image: 'https://picsum.photos/id/1011/200/200',
      isPremium: true,
      category: 'Social',
      serviceSubtype: 'Action sociale',
      openingHours: '08h00 - 16h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'as_d5',
    ),
    ServiceEntry(
      id: 'srv_d5_soc_2',
      name: 'Maison des Jeunes Japoma',
      description:
          'Orientation jeunesse, accompagnement projets et coaching insertion.',
      phone: '655 20 90 11',
      location: 'Douala 5e, Japoma',
      image: 'https://picsum.photos/id/839/200/200',
      isPremium: false,
      category: 'Social',
      serviceSubtype: 'Jeunesse',
      openingHours: '09h00 - 17h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_conseil_d5',
    ),
    ServiceEntry(
      id: 'srv_d5_cul_1',
      name: 'Complexe Sportif Ndogbong',
      description:
          'Activités sportives encadrées et compétitions inter-quartiers.',
      phone: '677 90 11 40',
      location: 'Douala 5e, Ndogbong',
      image: 'https://picsum.photos/id/1084/200/200',
      isPremium: false,
      category: 'Culture & Sport',
      serviceSubtype: 'Sport',
      openingHours: '07h00 - 21h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_d5',
    ),
    ServiceEntry(
      id: 'srv_d5_tr_1',
      name: 'Guichet Mobilité PK12',
      description:
          'Point d’information transport urbain et coordination des lignes locales.',
      phone: '654 88 20 50',
      location: 'Douala 5e, PK12',
      image: 'https://picsum.photos/id/1018/200/200',
      isPremium: false,
      category: 'Transport',
      serviceSubtype: 'Mobilité',
      openingHours: '06h30 - 20h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'st_d5',
    ),
    ServiceEntry(
      id: 'srv_d5_priv_1',
      name: 'LogiPro PK10',
      description:
          'Prestataire privé de transport léger et distribution urbaine pour commerces.',
      phone: '677 71 90 42',
      location: 'Douala 5e, PK10',
      image: 'https://picsum.photos/id/1062/200/200',
      isPremium: true,
      category: 'Transport',
      serviceSubtype: 'Transport privé',
      openingHours: '07h00 - 21h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'st_d5',
      isPrivate: true,
    ),
    ServiceEntry(
      id: 'srv_d5_priv_2',
      name: 'Cabinet Fiscalité Conseils D5',
      description:
          'Accompagnement privé pour formalités fiscales et comptables des TPE/PME.',
      phone: '699 52 18 64',
      location: 'Douala 5e, Logbessou',
      image: 'https://picsum.photos/id/1005/200/200',
      isPremium: false,
      category: 'Administration',
      serviceSubtype: 'Comptabilité privée',
      openingHours: '08h00 - 17h30',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'rm_d5',
      isPrivate: true,
    ),
    ServiceEntry(
      id: 'srv_d5_priv_3',
      name: 'Arena Sport Club Japoma',
      description:
          'Établissement sportif privé proposant coaching, cardio-training et activités collectives.',
      phone: '655 63 22 10',
      location: 'Douala 5e, Japoma',
      image: 'https://picsum.photos/id/1074/200/200',
      isPremium: false,
      category: 'Culture & Sport',
      serviceSubtype: 'Club privé',
      openingHours: '06h00 - 22h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_conseil_d5',
      isPrivate: true,
    ),
    ServiceEntry(
      id: 'srv_d5_priv_4',
      name: 'NetCity Solutions',
      description:
          'Centre privé de services numériques, assistance internet et support e-services.',
      phone: '690 88 44 19',
      location: 'Douala 5e, Ndogbong',
      image: 'https://picsum.photos/id/1044/200/200',
      isPremium: true,
      category: 'Social',
      serviceSubtype: 'Services numériques privés',
      openingHours: '08h30 - 19h00',
      isOnDuty: false,
      emergencyPhone: 'N/A',
      recipientId: 'cm_d5',
      isPrivate: true,
    ),
  ],
};

final Map<CommuneId, List<ServiceEntry>> kEssentialServicesByCommune = {
  CommuneId.douala2e: const [
    ServiceEntry(
      id: 'ess_d2_hop_1',
      name: 'Hôpital de District de New Bell',
      description:
          'Prise en charge des urgences générales, médecine et maternité avec service de garde.',
      phone: '233 43 21 00',
      location: 'Douala 2e, New Bell',
      image: 'https://picsum.photos/id/1060/200/200',
      isPremium: true,
      category: 'Hôpitaux',
      serviceSubtype: 'Hôpital',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '1510',
      recipientId: 'st_d2',
    ),
    ServiceEntry(
      id: 'ess_d2_cli_1',
      name: 'Clinique Sainte-Marie',
      description: 'Consultations spécialisées et soins ambulatoires.',
      phone: '699 33 11 22',
      location: 'Douala 2e, Bépanda',
      image: 'https://picsum.photos/id/1015/200/200',
      isPremium: false,
      category: 'Cliniques',
      serviceSubtype: 'Clinique',
      openingHours: '07h30 - 20h00',
      isOnDuty: false,
      emergencyPhone: '1510',
      recipientId: 'ec_d2',
    ),
    ServiceEntry(
      id: 'ess_d2_pha_1',
      name: 'Pharmacie de la Paix',
      description: 'Pharmacie de proximité avec permanence de nuit.',
      phone: '690 11 23 44',
      location: 'Douala 2e, Akwa',
      image: 'https://picsum.photos/id/431/200/200',
      isPremium: true,
      category: 'Pharmacies',
      serviceSubtype: 'Pharmacie',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '1510',
      recipientId: 'st_d2',
    ),
    ServiceEntry(
      id: 'ess_d2_pha_2',
      name: 'Pharmacie New Bell Santé',
      description: 'Dispensation de médicaments et conseil pharmaceutique.',
      phone: '655 22 31 78',
      location: 'Douala 2e, New Bell',
      image: 'https://picsum.photos/id/433/200/200',
      isPremium: false,
      category: 'Pharmacies',
      serviceSubtype: 'Pharmacie',
      openingHours: '07h30 - 21h00',
      isOnDuty: false,
      emergencyPhone: '1510',
      recipientId: 'st_d2',
    ),
    ServiceEntry(
      id: 'ess_d2_pol_1',
      name: 'Commissariat Central Douala 2e',
      description:
          'Intervention sécurité, plaintes et assistance citoyenne en continu.',
      phone: '233 40 88 90',
      location: 'Douala 2e, Akwa',
      image: 'https://picsum.photos/id/1043/200/200',
      isPremium: true,
      category: 'Commissariats',
      serviceSubtype: 'Police',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '117',
      recipientId: 'q_bali_d2',
    ),
    ServiceEntry(
      id: 'ess_d2_gen_1',
      name: 'Brigade de Gendarmerie de New Bell',
      description: 'Sécurité de proximité et interventions d’urgence.',
      phone: '677 55 60 60',
      location: 'Douala 2e, New Bell',
      image: 'https://picsum.photos/id/1011/200/200',
      isPremium: false,
      category: 'Gendarmerie',
      serviceSubtype: 'Gendarmerie',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '113',
      recipientId: 'q_newbell_d2',
    ),
    ServiceEntry(
      id: 'ess_d2_pom_1',
      name: 'Centre de Secours Deido',
      description: 'Réponse incendie, secours routier et catastrophes.',
      phone: '699 00 18 18',
      location: 'Douala 2e, Deido',
      image: 'https://picsum.photos/id/1027/200/200',
      isPremium: false,
      category: 'Pompiers',
      serviceSubtype: 'Sapeurs-pompiers',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '118',
      recipientId: 'st_d2',
    ),
  ],
  CommuneId.douala5e: const [
    ServiceEntry(
      id: 'ess_d5_hop_1',
      name: 'Hôpital de District de Logbessou',
      description:
          'Urgences médico-chirurgicales, consultations et maternité avec astreinte continue.',
      phone: '233 45 66 01',
      location: 'Douala 5e, Logbessou',
      image: 'https://picsum.photos/id/1003/200/200',
      isPremium: true,
      category: 'Hôpitaux',
      serviceSubtype: 'Hôpital',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '1510',
      recipientId: 'as_d5',
    ),
    ServiceEntry(
      id: 'ess_d5_cli_1',
      name: 'Clinique Espoir PK12',
      description: 'Soins de base, imagerie et consultations spécialisées.',
      phone: '677 22 90 44',
      location: 'Douala 5e, PK12',
      image: 'https://picsum.photos/id/1020/200/200',
      isPremium: false,
      category: 'Cliniques',
      serviceSubtype: 'Clinique',
      openingHours: '07h00 - 19h00',
      isOnDuty: false,
      emergencyPhone: '1510',
      recipientId: 'as_d5',
    ),
    ServiceEntry(
      id: 'ess_d5_pha_1',
      name: 'Pharmacie Logbessou Centre',
      description: 'Permanence de nuit et dispensation continue.',
      phone: '699 45 21 08',
      location: 'Douala 5e, Logbessou',
      image: 'https://picsum.photos/id/177/200/200',
      isPremium: true,
      category: 'Pharmacies',
      serviceSubtype: 'Pharmacie',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '1510',
      recipientId: 'as_d5',
    ),
    ServiceEntry(
      id: 'ess_d5_pha_2',
      name: 'Pharmacie PK10 Santé',
      description: 'Médicaments essentiels et conseil pharmaceutique.',
      phone: '655 62 71 40',
      location: 'Douala 5e, PK10',
      image: 'https://picsum.photos/id/425/200/200',
      isPremium: false,
      category: 'Pharmacies',
      serviceSubtype: 'Pharmacie',
      openingHours: '08h00 - 21h00',
      isOnDuty: false,
      emergencyPhone: '1510',
      recipientId: 'as_d5',
    ),
    ServiceEntry(
      id: 'ess_d5_pol_1',
      name: 'Commissariat de Logbessou',
      description:
          'Accueil, signalement de faits de sécurité et interventions d’urgence quartier.',
      phone: '699 47 77 10',
      location: 'Douala 5e, Logbessou',
      image: 'https://picsum.photos/id/1041/200/200',
      isPremium: true,
      category: 'Commissariats',
      serviceSubtype: 'Police',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '117',
      recipientId: 'q_logbessou_d5',
    ),
    ServiceEntry(
      id: 'ess_d5_gen_1',
      name: 'Brigade de Gendarmerie PK12',
      description: 'Maintien de l’ordre et interventions rapides.',
      phone: '677 01 82 91',
      location: 'Douala 5e, PK12',
      image: 'https://picsum.photos/id/820/200/200',
      isPremium: false,
      category: 'Gendarmerie',
      serviceSubtype: 'Gendarmerie',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '113',
      recipientId: 'q_pk12_d5',
    ),
    ServiceEntry(
      id: 'ess_d5_pom_1',
      name: 'Poste Sapeurs-Pompiers PK10',
      description:
          'Interventions incendie et secours rapide sur les axes PK8-PK12 et Japoma.',
      phone: '655 98 12 12',
      location: 'Douala 5e, PK10',
      image: 'https://picsum.photos/id/1067/200/200',
      isPremium: false,
      category: 'Pompiers',
      serviceSubtype: 'Sapeurs-pompiers',
      openingHours: '24h/24',
      isOnDuty: true,
      emergencyPhone: '118',
      recipientId: 'st_d5',
    ),
  ],
};
