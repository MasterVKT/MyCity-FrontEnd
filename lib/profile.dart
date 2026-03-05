import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'citizen_surveys.dart';
import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'message_state.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final communeState = context.watch<CommuneState>();
    final communeName = communeState.selectedCommune == null
        ? 'Commune non sélectionnée'
        : getCommuneInfo(communeState.selectedCommune!).displayName;
    final messageState = context.watch<MessageState>();
    final surveyState = context.watch<SurveyState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  color: Colors.blue,
                ),
                const Positioned(
                  bottom: 0,
                  child: CircleAvatar(
                    radius: 70,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 65,
                      backgroundImage: AssetImage('assets/images/Moi.jpg'),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: MediaQuery.of(context).size.width * 0.3,
                  child: FloatingActionButton(
                    mini: true,
                    child: const Icon(Icons.edit),
                    onPressed: () {
                      // Logique pour modifier la photo de profil
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Eric Vekout',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '+237 698 84 19 74',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card.outlined(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mon activité citoyenne • $communeName',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _ActivityChip(
                            icon: Icons.forward_to_inbox_outlined,
                            label: 'Messages envoyés',
                            value:
                                '${messageState.sentCountForCurrentCommune()}',
                          ),
                          _ActivityChip(
                            icon: Icons.how_to_vote,
                            label: 'Sondages votés',
                            value: '${surveyState.participatedCount}',
                          ),
                          _ActivityChip(
                            icon: Icons.notification_important_outlined,
                            label: 'À voter',
                            value: '${surveyState.unvotedCount}',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card.outlined(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.mail_outline),
                      title: const Text('Mes messages'),
                      onTap: () => Navigator.pushNamed(context, '/messages'),
                    ),
                    ListTile(
                      leading: const Icon(Icons.poll_outlined),
                      title: const Text('Mes sondages'),
                      onTap: () => Navigator.pushNamed(context, '/sondages'),
                    ),
                    ListTile(
                      leading: const Icon(Icons.description_outlined),
                      title: const Text('Mes démarches'),
                      onTap: () => Navigator.pushNamed(context, '/demarches'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.email),
                    title: const Text('Email'),
                    subtitle: const Text('vekout@yahoo.fr'),
                    trailing: const Icon(Icons.edit),
                    onTap: () {
                      // Logique pour modifier l'email
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.location_on),
                    title: const Text('Adresse'),
                    subtitle: const Text('Logpom, Carrefour Andem'),
                    trailing: const Icon(Icons.edit),
                    onTap: () {
                      // Logique pour modifier l'adresse
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.lock),
                    title: const Text('Changer le mot de passe'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // Naviguer vers la page de changement de mot de passe
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.notifications),
                    title: const Text('Paramètres de notification'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // Naviguer vers les paramètres de notification
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Logique de déconnexion
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
              child: const Text('Se déconnecter'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _ActivityChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ActivityChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.blue.withValues(alpha: 0.06),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
