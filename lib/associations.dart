import 'package:flutter/material.dart';
import 'sORaDetails.dart';

class AssociationPage extends StatelessWidget {
  const AssociationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Associations locales'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Tous'),
              Tab(text: 'Éducation'),
              Tab(text: 'Santé'),
              Tab(text: 'Culture'),
              Tab(text: 'Environnement'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            AssociationsList(category: 'Tous'),
            AssociationsList(category: 'Éducation'),
            AssociationsList(category: 'Santé'),
            AssociationsList(category: 'Culture'),
            AssociationsList(category: 'Environnement'),
          ],
        ),
      ),
    );
  }
}

class AssociationsList extends StatelessWidget {
  final String category;

  const AssociationsList({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> allAssociations = [
      {
        'name': 'Éduquer pour Demain',
        'description':
            'Éduquer pour Demain est une association qui œuvre pour l\'amélioration de l\'accès à l\'éducation pour tous les enfants de Douala. Nous organisons des cours de soutien et fournissons du matériel scolaire.',
        'phone': '6 55 12 34 56',
        'location': 'Douala 2e, New Bell',
        'image': 'https://picsum.photos/id/20/200/200',
        'isPremium': true,
        'category': 'Éducation'
      },
      {
        'name': 'Santé pour Tous',
        'description':
            'Santé pour Tous est dédiée à l\'amélioration de l\'accès aux soins de santé dans les quartiers défavorisés de Douala. Nous organisons des campagnes de vaccination et des consultations gratuites.',
        'phone': '6 77 23 45 67',
        'location': 'Douala 2e, Bépanda',
        'image': 'https://picsum.photos/id/30/200/200',
        'isPremium': true,
        'category': 'Santé'
      },
      {
        'name': 'Douala en Scène',
        'description':
            'Douala en Scène promeut les arts et la culture locale. Nous organisons des festivals, des expositions et des ateliers pour mettre en valeur les talents artistiques de notre ville.',
        'phone': '6 99 34 56 78',
        'location': 'Douala 2e, Akwa',
        'image': 'https://picsum.photos/id/40/200/200',
        'isPremium': true,
        'category': 'Culture'
      },
      {
        'name': 'Douala Verte',
        'description':
            'Douala Verte s\'engage pour la protection de l\'environnement et la promotion du développement durable. Nous organisons des campagnes de nettoyage et de sensibilisation.',
        'phone': '6 88 45 67 89',
        'location': 'Douala 2e, Bonanjo',
        'image': 'https://picsum.photos/id/50/200/200',
        'isPremium': false,
        'category': 'Environnement'
      },
      {
        'name': 'Les Petits Génies',
        'description':
            'Les Petits Génies propose des ateliers scientifiques ludiques pour éveiller la curiosité des enfants et stimuler leur intérêt pour les sciences.',
        'phone': '6 66 56 78 90',
        'location': 'Douala 2e, Bonapriso',
        'image': 'https://picsum.photos/id/60/200/200',
        'isPremium': false,
        'category': 'Éducation'
      },
      {
        'name': 'Cœur Solidaire',
        'description':
            'Cœur Solidaire organise des collectes de sang régulières et sensibilise la population à l\'importance du don de sang.',
        'phone': '6 44 67 89 01',
        'location': 'Douala 2e, Deido',
        'image': 'https://picsum.photos/id/70/200/200',
        'isPremium': true,
        'category': 'Santé'
      },
      {
        'name': 'Patrimoine Douala',
        'description':
            'Patrimoine Douala œuvre pour la préservation et la mise en valeur du patrimoine culturel et historique de la ville de Douala.',
        'phone': '6 33 78 90 12',
        'location': 'Douala 2e, Bali',
        'image': 'https://picsum.photos/id/80/200/200',
        'isPremium': false,
        'category': 'Culture'
      },
      {
        'name': 'Douala Propre',
        'description':
            'Douala Propre mobilise les citoyens pour des actions de nettoyage et d\'embellissement des espaces publics de la ville.',
        'phone': '6 22 89 01 23',
        'location': 'Douala 2e, Ndokoti',
        'image': 'https://picsum.photos/id/90/200/200',
        'isPremium': false,
        'category': 'Environnement'
      },
      {
        'name': 'Lire Ensemble',
        'description':
            'Lire Ensemble promeut la lecture auprès des jeunes en organisant des clubs de lecture et en distribuant des livres dans les écoles.',
        'phone': '6 11 90 12 34',
        'location': 'Douala 2e, Mboppi',
        'image': 'https://picsum.photos/id/100/200/200',
        'isPremium': false,
        'category': 'Éducation'
      },
      {
        'name': 'SOS Santé Mentale',
        'description':
            'SOS Santé Mentale offre un soutien psychologique gratuit et sensibilise à l\'importance de la santé mentale.',
        'phone': '6 00 01 23 45',
        'location': 'Douala 2e, Nkongmondo',
        'image': 'https://picsum.photos/id/110/200/200',
        'isPremium': false,
        'category': 'Santé'
      },
    ];

    List<Map<String, dynamic>> associations = allAssociations
        .where((association) =>
            category == 'Tous' || association['category'] == category)
        .toList();
    List<Map<String, dynamic>> premiumAssociations = associations
        .where((association) => association['isPremium'] == true)
        .toList();

    // Trier les associations par ordre alphabétique
    associations.sort((a, b) => a['name']!.compareTo(b['name']!));

    return ListView(
      children: [
        // Section Premium
        if (premiumAssociations.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Associations Premium',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ...premiumAssociations
                    .map((association) =>
                        AssociationCard(association: association))
                    .toList(),
              ],
            ),
          ),

        // Section des associations
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Toutes les associations',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...associations
                  .map((association) =>
                      AssociationCard(association: association))
                  .toList(),
            ],
          ),
        ),
      ],
    );
  }
}

class AssociationCard extends StatelessWidget {
  final Map<String, dynamic> association;

  const AssociationCard({super.key, required this.association});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(item: association, isService: false),
          ),
        );
      },
      child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Photo de profil
          CircleAvatar(
            backgroundImage: NetworkImage(association['image']!),
            radius: 25,
          ),
          const SizedBox(width: 12),
          // Contenu principal
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nom et téléphone
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        association['name']!,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      association['phone']!,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                // Localisation
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16, color: Colors.grey),
                    Expanded(
                      child: Text(
                        ' ${association['location']!}',
                        style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontStyle: FontStyle.italic),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Description
                Text(
                  association['description']!,
                  style: const TextStyle(fontSize: 14),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    )
    );
  }
}
