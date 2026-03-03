import 'package:flutter/material.dart';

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
  _AlertsListState createState() => _AlertsListState();
}

class _AlertsListState extends State<AlertsList> {
  final List<Alert> alerts = [
  Alert(
    title: "Risque élevé d'inondations",
    summary: "Risque d'inondations dans le quartier Nylon. Prenez les précautions nécessaires.",
    description: """
En raison des fortes pluies prévues dans les prochaines 48 heures, un risque élevé d'inondations est anticipé dans le quartier Nylon et ses environs. Les habitants sont priés de prendre les précautions suivantes :

1. Surélevez vos meubles et appareils électriques.
2. Préparez un kit d'urgence contenant de l'eau, des aliments non périssables, des médicaments essentiels et des documents importants.
3. Restez à l'écoute des médias locaux et de notre application pour les mises à jour.
4. En cas d'évacuation nécessaire, des centres d'hébergement seront ouverts à l'école primaire de Nylon et au gymnase municipal.
5. Pour toute urgence, contactez notre cellule de crise au 237 000 000 000.

La mairie surveille de près la situation et prend toutes les mesures nécessaires pour assurer votre sécurité.""",
    date: DateTime.now().subtract(const Duration(hours: 2)),
    severity: AlertSeverity.high,
  ),
  Alert(
    title: "Interruption planifiée de l'approvisionnement en eau",
    summary: "Coupure d'eau dans le quartier Akwa prévue demain de 8h à 14h pour travaux de maintenance.",
    description: """
La Camerounaise Des Eaux (CDE) nous informe d'une interruption planifiée de l'approvisionnement en eau dans le quartier Akwa, prévue demain de 8h à 14h. Cette coupure est nécessaire pour effectuer des travaux de maintenance critique sur le réseau de distribution.

Détails importants :
- Zone affectée : Tout le quartier Akwa, de l'avenue de la Liberté jusqu'à la rue de la Joie.
- Durée prévue : 6 heures (de 8h à 14h)
- Raison : Remplacement d'une vanne principale et réparation d'une fuite majeure

Recommandations aux résidents :
1. Stockez suffisamment d'eau pour couvrir vos besoins pendant la période de coupure.
2. Fermez tous les robinets pour éviter tout gaspillage lors du retour de l'eau.
3. Après le rétablissement du service, laissez couler l'eau quelques minutes avant utilisation.

La mairie s'excuse pour les désagréments causés et remercie les habitants pour leur compréhension. Pour toute question, contactez le service client de la CDE au 237 111 111 111.""",
    date: DateTime.now().subtract(const Duration(days: 1)),
    severity: AlertSeverity.medium,
  ),
  Alert(
    title: "Campagne de vaccination gratuite contre la polio",
    summary: "Vaccination gratuite contre la polio pour les enfants de 0 à 5 ans ce week-end à l'hôpital de district de Deido.",
    description: """
La mairie de Douala 2e, en partenariat avec le Ministère de la Santé Publique, organise une campagne de vaccination gratuite contre la poliomyélite pour tous les enfants âgés de 0 à 5 ans.

Détails de la campagne :
- Dates : Du samedi 15 au dimanche 16 juillet 2023
- Horaires : De 8h à 18h
- Lieu principal : Hôpital de district de Deido
- Centres de vaccination mobiles : École primaire de New-Bell, Marché de Nkololoun, Centre de santé de Bépanda

Informations importantes :
1. La vaccination est totalement gratuite.
2. Aucune pièce d'identité n'est requise.
3. Les parents doivent apporter le carnet de santé de l'enfant si disponible.
4. Des équipes mobiles se déplaceront également de porte-à-porte dans certaines zones.

Pourquoi vacciner ?
La polio est une maladie grave qui peut causer une paralysie permanente. La vaccination est le moyen le plus efficace de protéger nos enfants et d'éradiquer cette maladie.

Pour plus d'informations, contactez la ligne d'assistance dédiée au 237 222 222 222 ou consultez notre site web www.mairie-douala2.cm

Ensemble, protégeons l'avenir de nos enfants !""",
    date: DateTime.now().subtract(const Duration(days: 2)),
    severity: AlertSeverity.low,
  ),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: ListView.builder(
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          return AlertCard(alert: alerts[index]);
        },
      ),
    );
  }
}

class Alert {
  final String title;
  final String summary;
  final String description;
  final DateTime date;
  final AlertSeverity severity;

  Alert({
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
    return Card(
      surfaceTintColor: Color.fromARGB(179, 217, 217, 217),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: () {
          // Naviguez vers une page de détails de l'alerte ici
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
                  _buildSeverityIcon(),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      alert.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    _formatDate(alert.date),
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(alert.summary),
              const SizedBox(height: 8),
              const Text(
                "Appuyez pour plus de détails",
                style: TextStyle(
                  color: Colors.blue,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSeverityIcon() {
    IconData iconData;
    Color color;
    switch (alert.severity) {
      case AlertSeverity.low:
        iconData = Icons.info_outline;
        color = Colors.blue;
        break;
      case AlertSeverity.medium:
        iconData = Icons.warning_amber_rounded;
        color = Colors.orange;
        break;
      case AlertSeverity.high:
        iconData = Icons.error_outline;
        color = Colors.red;
        break;
    }
    return Icon(iconData, color: color);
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
                _buildSeverityIcon(),
                const SizedBox(width: 8),
                Text(
                  _formatDate(alert.date),
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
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
          ],
        ),
      ),
    );
  }

  Widget _buildSeverityIcon() {
    IconData iconData;
    Color color;
    switch (alert.severity) {
      case AlertSeverity.low:
        iconData = Icons.info_outline;
        color = Colors.blue;
        break;
      case AlertSeverity.medium:
        iconData = Icons.warning_amber_rounded;
        color = Colors.orange;
        break;
      case AlertSeverity.high:
        iconData = Icons.error_outline;
        color = Colors.red;
        break;
    }
    return Icon(iconData, color: color);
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
