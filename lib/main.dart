import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';
import 'package:mycity/alertes.dart';
//import 'package:provider/provider.dart';
import 'services.dart';
import 'associations.dart';
import 'profile.dart';
import 'notifications.dart';
import 'signaler.dart';
import 'calendrier.dart';
import 'suggestions.dart';
import 'suivi.dart';
import 'messages.dart';
import 'message_state.dart';
import 'notification_state.dart';
import 'citizen_surveys.dart';
import 'marketplace.dart';
import 'local_jobs.dart';
import 'tax_payment.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => MessageState()),
        ChangeNotifierProvider(create: (context) => NotificationState()),
        ChangeNotifierProvider(create: (context) => SurveyState()),
        ChangeNotifierProvider(create: (context) => MarketplaceState()),
        ChangeNotifierProvider(create: (context) => JobState()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyCity App',
      theme: ThemeData(
        colorScheme:
            ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 150, 171, 233)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MainContainer(child: HomePage()),
        '/services': (context) => const MainContainer(child: ServicePage()),
        '/associations': (context) =>
            const MainContainer(child: AssociationPage()),
        '/market': (context) => const MainContainer(child: MarketplacePage()),
        '/notifications': (context) =>
            const MainContainer(child: NotificationsPage()),
        '/profile': (context) => const ProfilePage(),
        '/signaler': (context) => const ReportPage(),
        '/alertes': (context) => const AlertsPage(),
        '/calendrier': (context) => const CalendarPage(),
        '/suggerer': (context) => const SuggestionPage(),
        '/suivi': (context) => const DocumentTrackingPage(),
        '/messages': (context) =>
            const MainContainer(child: PersonalMessagesPage()),
        '/sondages': (context) => const CitizenSurveysPage(),
        '/emplois': (context) => const LocalJobsPage(),
        '/tax_payment': (context) => const TaxPaymentPage(),

        // Ajoutez d'autres routes ici
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Mon Profil'),
            onTap: () {
              Navigator.pop(context); // Ferme le drawer
              Navigator.pushNamed(context, '/profile');
            },
          ),
          ListTile(
            leading: const Icon(Icons.warning_amber_rounded),
            title: const Text('Alertes'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/alertes');
            },
          ),
          ListTile(
            leading: const Icon(Icons.calendar_month_sharp),
            title: const Text('Calendrier'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/calendrier');
            },
          ),
          ListTile(
            leading: const Icon(Icons.campaign_rounded),
            title: const Text('Signaler'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/signaler');
            },
          ),
          ListTile(
            leading: const Icon(Icons.lightbulb_circle_rounded),
            title: const Text('Suggérer'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/suggerer');
            },
          ),
          ListTile(
            leading: const Icon(Icons.poll),
            title: const Text('Sondages'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/sondages');
            },
          ),
          ListTile(
            leading: const Icon(Icons.work),
            title: const Text('Emplois locaux'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/emplois');
            },
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text('Suivi de dossier'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/suivi');
            },
          ),
          ListTile(
            leading: const Icon(Icons.payments),
            title: const Text('Paiement de taxes'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/tax_payment');
            },
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app_rounded),
            title: const Text('Déconnexion'),
            onTap: () {
              Navigator.pop(context);
              // Naviguer vers la page des paramètres
            },
          ),
        ],
      ),
    );
  }
}

class _MyHomePageState extends State<MyHomePage> {
  final List<String> carouselImages = [
    'assets/images/c1.jpg',
    'assets/images/c2.jpg',
    'assets/images/c3.jpg',
    'assets/images/c4.jpg',
  ];

  final List<Post> posts = [
    Post(
      userName: "Mairie de Douala 2e",
      userAvatar: "assets/images/logo.png",
      timeAgo: "2h",
      content: """
    Nouvelle acquisition : La mairie de Douala 2e reçoit une tractopelle flambant neuve de marque Caterpillar.
    
    Ce mercredi 24 juillet 2024, à l'esplanade de l'hôtel de ville de Douala 2e, Me Denise Fampou, maire de la commune,
    a réceptionné une tractopelle modèle 3054 C turbocompresseur. Équipée d'une pelle rétro et d'une chargeuse de 250 bars,
    cette machine renforce le parc de matériel existant. Elle permettra de curer les drains, enlever les véhicules abandonnés
    sur la voie publique et lutter contre le désordre urbain.
    """,
      imageUrl: "assets/images/ExemplePost1.jpg",
      likes: 120,
      comments: 30,
    ),

    Post(
      userName: "Mairie de Douala 2e",
      userAvatar: "assets/images/logo.png",
      timeAgo: "5h",
      content: """
    34ème JOURNÉE DE L'ENFANT AFRICAIN : Me Denise FAMPOU offre des packs aux mineurs de la prison centrale de Newbell.
    
    Ce dimanche 16 juin 2024, à l'occasion de la 34ème Journée de l'Enfant Africain, l'exécutif municipal de Douala 2e,
    dirigé par Me Denise FAMPOU, a apporté un peu de réconfort aux mineurs de la prison centrale de Newbell.
    Au total, 80 enfants âgés de 13 à 18 ans ont reçu des mains des conseillers municipaux et des agents du service social
    de la commune des packs comprenant un seau, du sucre, du savon, des babouches, des maillots de sport, du tapioca,
    de l'eau, du jus et un repas. Les enfants ont exprimé leur gratitude envers leur bienfaitrice et ont chanté en son honneur.
    """,
      imageUrl: "assets/images/ExemplePost2.jpg",
      likes: 85,
      comments: 15,
    ),
    // Ajoutez plus de posts ici...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.topCenter,
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
              ),
              Expanded(
                child: ListView(
                  children: [
                    // Carrousel d'images
                    CarouselSlider(
                      options: CarouselOptions(
                        height: 200.0,
                        enlargeCenterPage: true,
                        autoPlay: true,
                        aspectRatio: 16 / 9,
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enableInfiniteScroll: true,
                        autoPlayAnimationDuration:
                            const Duration(milliseconds: 800),
                        viewportFraction: 0.8,
                      ),
                      items: carouselImages.map((url) {
                        return Container(
                          margin: const EdgeInsets.all(5.0),
                          child: ClipRRect(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(5.0)),
                            child: Image.asset(
                              url,
                              fit: BoxFit.cover,
                              width: 1000.0,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    // Fil d'actualité
                    ...posts.map((post) => PostCard(post: post)),
                  ],
                ),
              ),
            ]),
      ),
    );
  }
}

class Post {
  final String userName;
  final String userAvatar;
  final String timeAgo;
  final String content;
  final String imageUrl;
  final int likes;
  final int comments;

  Post({
    required this.userName,
    required this.userAvatar,
    required this.timeAgo,
    required this.content,
    required this.imageUrl,
    required this.likes,
    required this.comments,
  });
}

class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      margin: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(post.userAvatar),
            ),
            title: Text(post.userName),
            subtitle: Text(post.timeAgo),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(post.content),
          ),
          Image.asset(
            post.imageUrl,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${post.likes} Likes'),
                Text('${post.comments} Commentaires'),
              ],
            ),
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                icon: const Icon(Icons.thumb_up_outlined),
                label: const Text('Like'),
                onPressed: () {},
              ),
              TextButton.icon(
                icon: const Icon(Icons.comment_outlined),
                label: const Text('Commenter'),
                onPressed: () {},
              ),
              TextButton.icon(
                icon: const Icon(Icons.share_outlined),
                label: const Text('Partager'),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyHomePage(
      title: 'MyCity App',
    ); // Votre page d'accueil actuelle
  }
}

class MainContainer extends StatefulWidget {
  final Widget child;
  final int selectedIndex;

  const MainContainer({Key? key, required this.child, this.selectedIndex = 0})
      : super(key: key);

  @override
  _MainContainerState createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  int _selectedIndex = 0;
  //int _unreadMessages = 0;
  //int _unreadNotifications = 5; // Exemple de nombre de notifications non lues

  // void _updateUnreadMessagesCount() {
  //   setState(() {
  //     _unreadMessages = messages.where((m) => !m.isRead).length;
  //   });
  // }

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/', arguments: 0);
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/services', arguments: 1);
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/associations', arguments: 2);
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/market', arguments: 3);
        break;
      case 4:
        Navigator.pushReplacementNamed(context, '/messages', arguments: 4);
        break;
      case 5:
        Navigator.pushReplacementNamed(context, '/notifications', arguments: 5);
        // Réinitialiser le compteur de notifications non lues

        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final messageState = Provider.of<MessageState>(context);
    _selectedIndex = ModalRoute.of(context)?.settings.arguments as int? ?? 0;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
              height: 32,
            ),
            const SizedBox(width: 8),
            const Text('My City App'),
          ],
        ),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
            );
          },
        ),
      ),
      drawer: const AppDrawer(),
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          const BottomNavigationBarItem(
            icon: Icon(Icons.article_rounded),
            label: 'Actualité',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.business_center_rounded),
            label: 'Services',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.diversity_3_rounded),
            label: 'Associations',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.storefront),
            label: 'Marché',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.message),
                if (messageState.unreadCount > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 12,
                        minHeight: 12,
                      ),
                      child: Text(
                        '${messageState.unreadCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.notifications),
                if (Provider.of<NotificationState>(context).unreadCount > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '${Provider.of<NotificationState>(context).unreadCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            label: 'Notifications',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}
