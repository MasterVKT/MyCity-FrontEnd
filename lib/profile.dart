import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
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
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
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