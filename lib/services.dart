import 'package:flutter/material.dart';
import 'sORaDetails.dart';

class ServicePage extends StatelessWidget {
  const ServicePage({super.key});

  @override
  Widget build(BuildContext context) 
 {
    return DefaultTabController(
      length: 5, 
      child: Scaffold(
        appBar: AppBar(
          title: const  
 Text('Services locaux'),
          bottom: const TabBar(
            isScrollable: true, 
            tabs: [
              Tab(text: 'Tous'),
              Tab(text: 'Agriculture'),
              Tab(text: 'Alimentation'),
              Tab(text: 'Banques'),
              Tab(text: 'Autres'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ServicesList(category: 'Tous'),
            ServicesList(category: 'Agriculture'),
            ServicesList(category: 'Alimentation'),
            ServicesList(category: 'Banques'),
            ServicesList(category: 'Autres'),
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
   List<Map<String, dynamic>> allServices = [
      {'name': 'Chez Mama Elise', 'description': 'Découvrez Chez Mama Elise, votre référence pour la cuisine camerounaise authentique. Nous offrons des plats délicieux et copieux, préparés avec des ingrédients frais et locaux.', 'phone': '6 99 12 34 56', 'location': 'Douala 2e, Hôtel de Ville', 'image': 'https://picsum.photos/id/1005/200/200', 'isPremium': true, 'category': 'Alimentation'},
      {'name': 'BICEC', 'description': 'BICEC est votre partenaire financier de confiance au Cameroun. Nous proposons une large gamme de services bancaires et financiers adaptés aux particuliers et aux entreprises.', 'phone': '6 55 67 89 01', 'location': 'Douala 2e, Place du Gouvernement', 'image': 'https://picsum.photos/id/1011/200/200', 'isPremium': true, 'category': 'Banques'},
      {'name': 'Boulangerie La Mie Dorée', 'description': 'La Boulangerie La Mie Dorée vous accueille avec ses délicieuses odeurs de pain frais. Nous proposons un large choix de pains, de viennoiseries et de pâtisseries.', 'phone': '6 82 34 56 78', 'location': 'Douala 2e, Marché Mboppi', 'image': 'https://picsum.photos/id/1025/200/200', 'isPremium': true, 'category': 'Alimentation'},
      {'name': 'Afriland First Bank', 'description': 'Afriland First Bank vous offre des solutions bancaires et d\'épargne personnalisées pour répondre à vos besoins.', 'phone': '6 77 90 12 34', 'location': 'Douala 2e, Bonanjo', 'image': 'https://picsum.photos/id/1076/200/200', 'isPremium': false, 'category': 'Banques'},
      {'name': 'Alimentation Chez Tantie', 'description': 'Alimentation Chez Tantie est votre épicerie de quartier de confiance. Nous proposons une sélection de produits alimentaires de base, des produits frais et des produits locaux.', 'phone': '6 56 78 90 12', 'location': 'Douala 2e, New Bell', 'image': 'https://picsum.photos/id/1084/200/200', 'isPremium': false, 'category': 'Alimentation'},
      {'name': 'Plantations Mboa', 'description': 'Plantations Mboa vous propose des produits frais et de saison, cultivés avec soin et respect de l\'environnement.', 'phone': '6 95 23 45 67', 'location': 'Douala 2e, Bassa', 'image': 'https://picsum.photos/id/1016/200/200', 'isPremium': true, 'category': 'Agriculture'},
      {'name': 'Garage Njangui Auto', 'description': 'Garage Njangui Auto est votre partenaire de confiance pour l\'entretien et la réparation de votre véhicule.', 'phone': '6 91 01 23 45', 'location': 'Douala 2e, Nkongmondo', 'image': 'https://picsum.photos/id/1018/200/200', 'isPremium': false, 'category': 'Autres'},
      {'name': 'Jardin Biologique de Douala', 'description': 'Le Jardin Biologique de Douala vous propose des fruits et légumes de saison, cultivés sans pesticides ni engrais chimiques.', 'phone': '6 88 89 01 23', 'location': 'Douala 2e, Bépanda', 'image': 'https://picsum.photos/id/1022/200/200', 'isPremium': false, 'category': 'Agriculture'},
      {'name': 'Restaurant Saveurs d\'Afrique', 'description': 'Le Restaurant Saveurs d\'Afrique vous invite à découvrir une cuisine camerounaise savoureuse et authentique.', 'phone': '6 57 89 01 23', 'location': 'Douala 2e, Akwa', 'image': 'https://picsum.photos/id/1035/200/200', 'isPremium': false, 'category': 'Alimentation'},
      {'name': 'Salon de Coiffure Chez Jolie', 'description': 'Le Salon de Coiffure Chez Jolie vous accueille dans une ambiance chaleureuse et relaxante.', 'phone': '6 61 02 03 04', 'location': 'Douala 2e, Bali', 'image': 'https://picsum.photos/id/1039/200/200', 'isPremium': false, 'category': 'Autres'},
    ];

    List<Map<String, dynamic>> services = allServices.where((service) => category == 'Tous' || service['category'] == category).toList();
    List<Map<String, dynamic>> premiumServices = services.where((service) => service['isPremium'] == true).toList();

    // Trier les services par ordre alphabétique
    services.sort((a, b) => a['name']!.compareTo(b['name']!));

    return ListView(
      children: [
        // Section Premium
        if (premiumServices.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Services Premium',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ...premiumServices.map((service) => ServiceCard(service: service)).toList(),
              ],
            ),
          ),

        // Section des services
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tous les services',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...services.map((service) => ServiceCard(service: service)).toList(),
            ],
          ),
        ),
      ],
    );
  }
}

class ServiceCard extends StatelessWidget {
  final Map<String, dynamic> service;

  const ServiceCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(item: service, isService: true),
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
            backgroundImage: NetworkImage(service['image']!),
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
                        service['name']!,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      service['phone']!,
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
                        ' ${service['location']!}',
                        style: const TextStyle(fontSize: 12, color: Colors.grey, fontStyle: FontStyle.italic),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Description
                Text(
                  service['description']!,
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