import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';
import 'package:mycity/alertes.dart';
import 'services.dart';
import 'essential_services.dart';
import 'associations.dart';
import 'profile.dart';
import 'notifications.dart';
import 'signaler.dart';
import 'calendrier.dart';
import 'suggestions.dart';
import 'suivi.dart';
import 'comment_state.dart';
import 'messages.dart';
import 'message_state.dart';
import 'notification_state.dart';
import 'citizen_surveys.dart';
import 'marketplace.dart';
import 'local_jobs.dart';
import 'tax_payment.dart';
import 'responsables.dart';
import 'projets.dart';
import 'demarches.dart';
import 'commune/commune_bootstrap_page.dart';
import 'commune/commune_model.dart';
import 'commune/commune_selection_page.dart';
import 'commune/commune_state.dart';
import 'shared/comment_thread.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CommuneState()),
        ChangeNotifierProvider(create: (context) => MessageState()),
        ChangeNotifierProvider(create: (context) => NotificationState()),
        ChangeNotifierProvider(create: (context) => SurveyState()),
        ChangeNotifierProvider(create: (context) => CommentState()),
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
            ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 150, 171, 233)),
        useMaterial3: true,
      ),
      initialRoute: '/bootstrap',
      routes: {
        '/bootstrap': (context) => const CommuneBootstrapPage(),
        '/commune/select': (context) => const CommuneSelectionPage(),
        '/': (context) => const MainContainer(child: HomePage()),
        '/services': (context) => const MainContainer(child: ServicePage()),
        '/services/essentiels': (context) =>
          const MainContainer(child: EssentialServicesPage()),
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
        '/responsables': (context) => const OfficialsDirectoryPage(),
        '/projets': (context) => const ProjectsPage(),
        '/demarches': (context) => const AdminProceduresPage(),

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
    final surveyState = context.watch<SurveyState>();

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
            leading: const Icon(Icons.forward_to_inbox_outlined),
            title: const Text('Écrire à un responsable'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ComposeMessagePage(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.location_city_outlined),
            title: const Text('Changer de commune'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/commune/select');
            },
          ),
          ListTile(
            leading: const Icon(Icons.groups_2_outlined),
            title: const Text('Nos Responsables'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/responsables');
            },
          ),
          ListTile(
            leading: const Icon(Icons.construction_outlined),
            title: const Text('Travaux & Projets'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/projets');
            },
          ),
          ListTile(
            leading: const Icon(Icons.account_tree_outlined),
            title: const Text('Guide des démarches'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/demarches');
            },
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
            leading: const Icon(Icons.local_hospital_outlined),
            title: const Text('Santé & Sécurité'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/services/essentiels');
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
            trailing: surveyState.unvotedCount > 0
                ? CircleAvatar(
                    radius: 10,
                    child: Text(
                      '${surveyState.unvotedCount}',
                      style: const TextStyle(fontSize: 10),
                    ),
                  )
                : null,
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

  @override
  Widget build(BuildContext context) {
    final communeState = context.watch<CommuneState>();
    final communeId = communeState.selectedCommune ?? CommuneId.douala2e;
    final posts = _postsByCommune[communeState.selectedCommune] ??
        _postsByCommune[CommuneId.douala2e]!;
    final officials = kOfficialsByCommune[communeId] ?? const <Official>[];
    final projects =
        kProjectsByCommune[communeId] ?? const <MunicipalProject>[];
    final surveyState = context.watch<SurveyState>();
    final activeSurveys =
        surveyState.surveys.where((survey) => !survey.isClosed).toList();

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
                    const SizedBox(height: 8),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Vos Élus',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(
                      height: 122,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: officials.length,
                        itemBuilder: (context, index) {
                          final official = officials[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      OfficialDetailPage(official: official),
                                ),
                              );
                            },
                            child: Container(
                              width: 220,
                              margin: const EdgeInsets.all(8),
                              child: Card.outlined(
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundImage:
                                            NetworkImage(official.imageUrl),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              official.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              official.role,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Projets phares',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    ...projects.take(2).map(
                          (project) => Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            child: ProjectPreviewCard(
                              project: project,
                              compact: true,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ProjectDetailPage(project: project),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                    if (activeSurveys.isNotEmpty)
                      Card.outlined(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          leading: const Icon(Icons.how_to_vote),
                          title: const Text('Sondage du moment'),
                          subtitle: Text(activeSurveys.first.title),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            Navigator.pushNamed(context, '/sondages');
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ]),
      ),
    );
  }
}

class Post {
  final String id;
  final String userName;
  final String userAvatar;
  final String timeAgo;
  final String content;
  final String imageUrl;
  final int likes;
  final List<String> initialComments;

  Post({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.timeAgo,
    required this.content,
    required this.imageUrl,
    required this.likes,
    required this.initialComments,
  });
}

class PostCard extends StatefulWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;

  @override
  void initState() {
    super.initState();
    _likes = widget.post.likes;
  }

  @override
  Widget build(BuildContext context) {
    final commentState = context.watch<CommentState>();
    final comments = commentState.getComments(
      widget.post.id,
      seedComments: widget.post.initialComments,
    );

    return Card.outlined(
      margin: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(widget.post.userAvatar),
            ),
            title: Text(widget.post.userName),
            subtitle: Text(widget.post.timeAgo),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(widget.post.content),
          ),
          Image.asset(
            widget.post.imageUrl,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$_likes Likes'),
                Text('${comments.length} Commentaires'),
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
                onPressed: () {
                  setState(() {
                    _likes += 1;
                  });
                },
              ),
              TextButton.icon(
                icon: const Icon(Icons.comment_outlined),
                label: const Text('Commenter'),
                onPressed: () {
                  _showCommentsBottomSheet(context);
                },
              ),
              TextButton.icon(
                icon: const Icon(Icons.share_outlined),
                label: const Text('Partager'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Publication partagée')),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showCommentsBottomSheet(BuildContext context) {
    CommentThread.openBottomSheet(
      context: context,
      getComments: () {
        return context.read<CommentState>().getComments(
              widget.post.id,
              seedComments: widget.post.initialComments,
            );
      },
      onSubmit: (value) async {
        await context.read<CommentState>().addComment(widget.post.id, value);
      },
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

  const MainContainer({super.key, required this.child, this.selectedIndex = 0});

  @override
  State<MainContainer> createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
    // Charger les données initiales pour la commune active
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadDataForCurrentCommune();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadDataForCurrentCommune();
  }

  void _loadDataForCurrentCommune() {
    final communeState = context.read<CommuneState>();
    final messageState = context.read<MessageState>();
    final notificationState = context.read<NotificationState>();
    final surveyState = context.read<SurveyState>();
    final marketplaceState = context.read<MarketplaceState>();
    final jobState = context.read<JobState>();

    messageState.loadMessagesForCommune(communeState.selectedCommune);
    notificationState.loadNotificationsForCommune(communeState.selectedCommune);
    surveyState.loadSurveysForCommune(communeState.selectedCommune);
    marketplaceState.loadProductsForCommune(communeState.selectedCommune);
    jobState.loadJobsForCommune(communeState.selectedCommune);
  }
  //int _unreadMessages = 0;
  //int _unreadNotifications = 5; // Exemple de nombre de notifications non lues

  // void _updateUnreadMessagesCount() {
  //   setState(() {
  //     _unreadMessages = messages.where((m) => !m.isRead).length;
  //   });
  // }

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
    final communeState = context.watch<CommuneState>();
    final communeName = communeState.selectedCommune == null
        ? 'Commune non sélectionnée'
        : getCommuneInfo(communeState.selectedCommune!).displayName;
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('My City App'),
                Text(
                  communeName,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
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

final Map<CommuneId, List<Post>> _postsByCommune = {
  CommuneId.douala2e: [
    Post(
      id: 'post_d2_1',
      userName: 'Mairie de Douala 2e',
      userAvatar: 'assets/images/logo.png',
      timeAgo: '2h',
      content:
          'Nouvelle acquisition : la mairie de Douala 2e reçoit une tractopelle pour renforcer les opérations d\'assainissement et de curage dans plusieurs quartiers.',
      imageUrl: 'assets/images/ExemplePost1.jpg',
      likes: 120,
      initialComments: [
        'Excellente initiative pour nos quartiers.',
        'Merci pour cet investissement utile.',
        'On espère voir les effets rapidement.',
      ],
    ),
    Post(
      id: 'post_d2_2',
      userName: 'Mairie de Douala 2e',
      userAvatar: 'assets/images/logo.png',
      timeAgo: '5h',
      content:
          'Journée de l\'Enfant Africain : une opération sociale a été menée auprès des mineurs de Newbell avec distribution de kits de soutien.',
      imageUrl: 'assets/images/ExemplePost2.jpg',
      likes: 85,
      initialComments: [
        'Bravo pour cette action sociale.',
        'Très belle initiative envers les enfants.',
      ],
    ),
  ],
  CommuneId.douala5e: [
    Post(
      id: 'post_d5_1',
      userName: 'Mairie de Douala 5e',
      userAvatar: 'assets/images/logo.png',
      timeAgo: '1h',
      content:
          'Lancement des travaux de réhabilitation de la voirie au quartier Logbessou (tronçon PK8-PK10). Durée estimée : 3 semaines.',
      imageUrl: 'assets/images/ExemplePost1.jpg',
      likes: 142,
      initialComments: [
        'Très attendu dans ce secteur, merci.',
        'Bon courage aux équipes de terrain.',
      ],
    ),
    Post(
      id: 'post_d5_2',
      userName: 'Service Hygiène — Mairie Douala 5e',
      userAvatar: 'assets/images/logo.png',
      timeAgo: '4h',
      content:
          'Campagne de salubrité publique ce samedi à Ndogbong et Mbanya. Merci de déposer les déchets encombrants aux points de collecte.',
      imageUrl: 'assets/images/ExemplePost2.jpg',
      likes: 97,
      initialComments: [
        'Présent samedi avec les voisins.',
        'Merci de partager les points de collecte.',
      ],
    ),
  ],
};
